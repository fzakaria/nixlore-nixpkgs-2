From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oci-seccomp-bpf-hook does not work at runtime
Date: Mon, 24 Aug 2020 12:28:20 +0000
Message-ID: <96111.c679096663@nixpkgs.nixlore.dev>
In-Reply-To: <96111@nixpkgs.nixlore.dev>
References: <96111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96111#issuecomment-679096663
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it looks like that the referring headers are missing from any nix package:
```
#include <linux/bpf.h>
#include <linux/nsproxy.h>
#include <linux/pid_namespace.h>
#include <linux/ns_common.h>
#include <linux/sched.h>
#include <linux/tracepoint.h>
```
:thinking:
