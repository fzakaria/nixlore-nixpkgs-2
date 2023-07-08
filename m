From: "danielpza" <danielpza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: volta node installed version not working
Date: Sat, 08 Jul 2023 21:27:41 +0000
Message-ID: <242338.c1627507290@nixpkgs.nixlore.dev>
In-Reply-To: <242338@nixpkgs.nixlore.dev>
References: <242338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242338#issuecomment-1627507290
X-GitHub-Login: danielpza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried using nixos-unstable and installing volta at system level, to no avail:
```nix
  environment.systemPackages = with pkgs; [ volta ];
```
```
❯ echo $VOLTA_HOME
/home/daniel/.volta

❯ volta install node
success: installed and set node@18.16.1 (with npm@9.5.1) as default

❯ which node
/home/daniel/.volta/bin/node

❯ node --version
Volta error: Node is not available.

To run any Node command, first set a default version using `volta install node`
Error details written to /home/daniel/.volta/log/volta-error-2023-07-08_17_26_40.331.log

❯ volta which node
/home/daniel/.volta/tools/image/node/18.16.1/bin/node
 
❯ /home/daniel/.volta/tools/image/node/18.16.1/bin/node --version
bash: /home/daniel/.volta/tools/image/node/18.16.1/bin/node: cannot execute: required file not found
```
 cat /home/daniel/.volta/log/volta-error-2023-07-08_17_26_40.331.log
<pre>
"node" "--version"
Volta v1.1.1

Node is not available.

To run any Node command, first set a default version using `volta install node`

Error cause: No such file or directory (os error 2)
</pre>
