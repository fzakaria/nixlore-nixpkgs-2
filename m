From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: fix broken interpreter after recent update
Date: Sat, 21 Jan 2023 05:39:54 +0000
Message-ID: <209844.c1399185135@nixpkgs.nixlore.dev>
In-Reply-To: <209844@nixpkgs.nixlore.dev>
References: <209844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209844#issuecomment-1399185135
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the impatient:

```nix
gitkraken.overrideAttrs ({ pname, postFixup, ... }: {
  postFixup = ''
    ${postFixup}
    pushd $out/share/${pname}
    for file in chrome-sandbox chrome_crashpad_handler; do
      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $file
    done
    popd
  '';
})
```
