From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: interception-tools does not function whatsoever
Date: Wed, 10 Aug 2022 22:06:39 +0000
Message-ID: <185967.c1211332422@nixpkgs.nixlore.dev>
In-Reply-To: <185967@nixpkgs.nixlore.dev>
References: <185967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185967#issuecomment-1211332422
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as for your bug report, here's a guess:
```diff
       services.interception-tools = {
         enable = true;
         plugins = [ pkgs.interception-tools-plugins.dual-function-keys ];
         udevmonConfig = ''
-           - JOB: "intercept-input -g $DEVNODE | dual-function-keys -c ./dual-function-keys.yml | uinput -d $DEVNODE"
+           - JOB: "intercept-input -g $DEVNODE | dual-function-keys -c ${./dual-function-keys.yml} | uinput -d $DEVNODE"
             DEVICE:
               NAME: "SEMICO USB Keyboard"
         '';
       };
```
