From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z3: use python3
Date: Sun, 27 Nov 2022 00:56:09 +0000
Message-ID: <202797.c1328143482@nixpkgs.nixlore.dev>
In-Reply-To: <202797@nixpkgs.nixlore.dev>
References: <202797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202797#issuecomment-1328143482
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm failing to build `acl2` with this:
```
   | Using default SMT-trusted-cp...
   | ; SMT solver: `python /tmp/py_file/smtlink.NPhwN`: 0.19 sec, 0 bytes
   | 
   | 
   | HARD ACL2 ERROR in SMT-RUN=>SMT-INTERPRET:  Z3 failure: ("Traceback (most recent call last):"
   |                                                          "File \"/tmp/py_file/smtlink.NPhwN\", line 4, in <module>"
   |                                                          "from ACL2_to_Z3 import *"
   |                                                          "File \"/nix/store/369a2pdq1idjyig0ylad1chvd42r6985-acl2-8.5/share/acl2/books/projects/smtlink/z3_interface/ACL2_to_Z3.py\", line 9, in <module>"
   |                                                          "from z3 import *"
   |                                                          "ModuleNotFoundError: No module named 'z3'")
   | 
   | 
   | 
   | 
   | ACL2 Error in ( DEFTHM POLY-INEQ-EXAMPLE ...):  Evaluation aborted.
   | To debug see :DOC print-gv, see :DOC trace, and see :DOC wet.
```
Failure suggests it's python related, aarch64-linux.
