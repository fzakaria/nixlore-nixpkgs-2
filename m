From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio Native debugging is broken on Canary and Dev
Date: Mon, 29 Mar 2021 22:21:27 +0000
Message-ID: <117985.c809751380@nixpkgs.nixlore.dev>
In-Reply-To: <117985@nixpkgs.nixlore.dev>
References: <117985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117985#issuecomment-809751380
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs do seem to confirm `dontPatchShebangs` not being respected.
```
android-studio-canary> patching script interpreter paths in /nix/store/z5v2xsssia1b7j5q056svwwslhnpv59l-android-studio-canary-2020.3.1.10-unwrapped
android-studio-canary> /nix/store/z5v2xsssia1b7j5q056svwwslhnpv59l-android-studio-canary-2020.3.1.10-unwrapped/bin/lldb/android/start_lldb_server.sh: interpreter directive changed from "#!/system/bin/sh" to "/nix/store/w65ydq10abi813fi7d5j7afdcrxj3aqq-bash-4.4-p23/bin/sh"
```

I am unsure as to why this happens only on the `dev` and `canary` branches, as they get called in the exact same way as the `stable` and `beta` branches which do not have this issue.
