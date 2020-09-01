From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add oci-seccomp-bpf-hook
Date: Tue, 01 Sep 2020 07:22:01 +0000
Message-ID: <96761.c684510297@nixpkgs.nixlore.dev>
In-Reply-To: <96761@nixpkgs.nixlore.dev>
References: <96761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96761#issuecomment-684510297
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `programs.bcc` uses `config.boot.kernelPackages.bcc` so it uses whatever the system kernel is set to, this hook will always depend on the default kernel, does that make a difference?

Yes I think so. The hook has to choose the same kernel sources like present on the system. I switched to the latest 5.8 kernel and applied a small patch to the hook:
```patch
diff --git a/oci-seccomp-bpf-hook.go b/oci-seccomp-bpf-hook.go
index 416c6f6..6d075d9 100644
--- a/oci-seccomp-bpf-hook.go
+++ b/oci-seccomp-bpf-hook.go
@@ -10,7 +10,6 @@ import (
 	"io/ioutil"
 	"log/syslog"
 	"os"
-	"os/exec"
 	"os/signal"
 	"path/filepath"
 	"runtime"
@@ -20,6 +19,7 @@ import (
 	"sync"
 	"syscall"
 	"time"
+	"unsafe"
 
 	"github.com/iovisor/gobpf/bcc"
 	spec "github.com/opencontainers/runtime-spec/specs-go"
@@ -30,6 +30,12 @@ import (
 	logrus_syslog "github.com/sirupsen/logrus/hooks/syslog"
 )
 
+/*
+#cgo LDFLAGS: -lbcc
+#include <bcc/bcc_common.h>
+*/
+import "C"
+
 const (
 	// BPFTimeout is the timeout in seconds to wait for the child process to signal
 	// that the eBPF program finished compiling and attached to the tracee.
@@ -95,23 +101,25 @@ func main() {
 	}
 }
 
-// modprobe the specified module.
-func modprobe(module string) error {
-	bin, err := exec.LookPath("modprobe")
-	if err != nil {
-		// Fallback to `/usr/sbin/modprobe`.  The environment may be
-		// empty.  If that doesn't exist either, we'll fail below.
-		bin = "/usr/sbin/modprobe"
+func initBPF() error {
+	logrus.Info("Initializing BFP")
+	cs := C.CString("")
+	defer C.free(unsafe.Pointer(cs))
+
+	c := C.bpf_module_create_c_from_string(cs, 2, nil, 0, true, nil)
+	if c == nil {
+		return errors.New("building BPF module from string failed")
+
 	}
-	return exec.Command(bin, module).Run()
+	logrus.Info("BFP up and running")
+	return nil
 }
 
 // detachAndTrace re-executes the current executable to "fork" in go-ish way and
 // traces the provided PID.
 func detachAndTrace() error {
-	logrus.Info("Trying to load `kheaders` module")
-	if err := modprobe("kheaders"); err != nil {
-		logrus.Infof("Loading `kheaders` failed, continuing in hope kernel headers reside on disk: %v", err)
+	if err := initBPF(); err != nil {
+		return errors.Wrap(err, "init BPF")
 	}
 
 	// Read the State spec from stdin and unmarshal it.
```
Then running the hook should build an example BPF module which automatically loads the kernel headers, but:
```
Error: chdir(/nix/store/6wccjk70rnw61jy2xfn357v6aljy394v-linux-5.7.18-dev/lib/modules/5.8.4/build):
```
The funny part is now, this issue only happens if the hook gets executed through Podman. If I run the hook manually (with sudo on my current user), then it seems to pick the right path and every further invocation of the hook (even through podman) will work from now on.

I applied a small patch
