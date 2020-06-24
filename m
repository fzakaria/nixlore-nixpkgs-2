From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.debugpy: package request
Date: Wed, 24 Jun 2020 22:30:10 +0000
Message-ID: <89592.c649106928@nixpkgs.nixlore.dev>
In-Reply-To: <89592@nixpkgs.nixlore.dev>
References: <89592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89592#issuecomment-649106928
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark Thanks a lot! The cli seems to work for me as well.

In Emacs, I seem to get something with the following changes to dap-mode:

``` diff
---
 dap-python.el | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/dap-python.el b/dap-python.el
index 09ced1f..c8272e2 100644
--- a/dap-python.el
+++ b/dap-python.el
@@ -190,7 +190,7 @@ as the pyenv version then also return nil. This works around https://github.com/
          (module (plist-get conf :module)))
 
     (plist-put conf :program-to-start
-               (format "%s%s -m ptvsd --wait --host %s --port %s %s %s %s"
+               (format "%s%s -m debugpy --listen %s:%s --wait-for-client %s %s %s"
                        (or dap-python-terminal "")
                        (shell-quote-argument python-executable)
                        host
@@ -215,7 +215,7 @@ as the pyenv version then also return nil. This works around https://github.com/
          (module (plist-get conf :module)))
 
     (plist-put conf :program-to-start
-               (format "%s%s -m ptvsd --wait --host %s --port %s %s %s %s"
+               (format "%s%s -m debugpy --listen %s:%s --wait-for-client %s %s %s"
                        (or dap-python-terminal "")
                        (shell-quote-argument python-executable)
                        host
@@ -238,7 +238,7 @@ as the pyenv version then also return nil. This works around https://github.com/
                                    :cwd nil
                                    :module nil
                                    :program nil
-                                   :request "launch"
+                                   :request "attach"
                                    :name "Python :: Run file (buffer)"))
 
 (dap-register-debug-template "Python :: Run pytest (buffer)"
-- 
2.27.0
```

Every other adapter uses `launch` locally, so this is probably not right. `Vimspector` seems to use `launch` for local debugging (https://github.com/puremourning/vimspector#python) and `attach` for remote debugging. I haven't inspected the source or tests of either `Vimspector` or `debugpy` very carefully. I'll take a closer look within the next few days.

It would be great if you could submit your derivation upstream here.
