From: "Gabriella Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.builder: Instruct user not to disable firewall
Date: Mon, 02 Jan 2023 19:24:34 +0000
Message-ID: <208792.patch.e330331f4360@nixpkgs.nixlore.dev>
In-Reply-To: <208792@nixpkgs.nixlore.dev>
References: <208792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208792/commits/e330331f43606b3d339082c22292397407acb26b
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that it's not necessary to disable the firewall
because `qemu` by default binds to all ports (`0.0.0.0`),
including `127.0.0.1`.

Ideally, we would configure `qemu` to bind to `127.0.0.1` so
that the user would not even be prompted to disable their
firewall, but that doesn't work for unprivileged services on
macOS.

You heard that right.  On macOS an unprivileged service can
bind to `0.0.0.0:22` but not `127.0.0.1:22`. See:

https://developer.apple.com/forums/thread/674179

… so right now the lesser evil is just telling users to
not disable the firewall rather than requiring them to run
the script with `sudo`.
---
 doc/builders/special/darwin-builder.section.md | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
index af9de5751b2c..a1b256e38326 100644
--- a/doc/builders/special/darwin-builder.section.md
+++ b/doc/builders/special/darwin-builder.section.md
@@ -20,6 +20,19 @@ To launch the builder, run the following flake:
 $ nix run nixpkgs#darwin.builder
 ```
 
+> Note: The first time you run this macOS will ask you if you want to open your
+> firewall to accept incoming connections.  You can deny that request because it
+> is not necessary to open your firewall to use the builder.
+>
+> This weird behavior is due to an inconsistency in macOS where it only permits
+> unprivileged processes (e.g. `qemu`) to bind to privileged ports (e.g. port
+> 22 for SSH) if they bind the port on all IP addresses (`0.0.0.0`) but not to
+> specific IP addresses (e.g. `127.0.0.1`).  For more details, see:
+> [Binding on priviledged ports on macOS](https://developer.apple.com/forums/thread/674179).
+>
+> This means that the `qemu` VM has to gratuitously request access to all
+> network interfaces even though it only needs to bind to `127.0.0.1`.
+
 That will prompt you to enter your `sudo` password:
 
 ```
