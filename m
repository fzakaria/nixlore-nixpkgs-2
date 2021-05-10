From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Example for option services.tor.settings.HidServAuth
Date: Mon, 10 May 2021 09:01:58 +0000
Message-ID: <122429.c836432272@nixpkgs.nixlore.dev>
In-Reply-To: <122429@nixpkgs.nixlore.dev>
References: <122429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122429#issuecomment-836432272
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
nix-repl> :l <nixpkgs/lib>
nix-repl> concatMapStringsSep "\n" (settings: settings.onion + " " + settings.auth) [ {auth="code"; onion="my.onion";}]
"my.onion code"
```
Looks like the "+" is needed (as expected), but this alone isn't sufficient for either attempt 1 or attempt 2 (from https://github.com/NixOS/nixpkgs/issues/122429#issue-883746160 ) to succeed.
