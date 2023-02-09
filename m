From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cppcheck "Failed to load std.cfg"
Date: Thu, 09 Feb 2023 09:01:27 +0000
Message-ID: <215462.c1423846847@nixpkgs.nixlore.dev>
In-Reply-To: <215462@nixpkgs.nixlore.dev>
References: <215462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215462#issuecomment-1423846847
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this error seems to happen even without the `--std=c++20`. I tried adding

```nix
doInstallCheck = true;
postInstallCheck = ''
  runHook preInstallCheck

  echo "int main() {}" > main.cpp
  $out/bin/cppcheck main.cpp > /dev/null

  runHook postInstallCheck
'';
```

and it fails the build with the same error.
