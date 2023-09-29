From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-functions-core-tools unable to interface with azure
Date: Fri, 29 Sep 2023 18:03:46 +0000
Message-ID: <139102.c1741294909@nixpkgs.nixlore.dev>
In-Reply-To: <139102@nixpkgs.nixlore.dev>
References: <139102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139102#issuecomment-1741294909
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW `func.dll` can be binary patched to fix this. It's not pretty but it works.
After adding input `python3Packages`, the following postPatch works:
```
    postPatch = ''
      # Patch hardcoded /bin/bash to /bin/sh in func.dll
      ${python3Packages.python}/bin/python3 -c '
bash = b"".join([x.to_bytes(2,"little") for x in b"/bin/bash"])
sh = b"".join([x.to_bytes(2,"little") for x in b"/bin/sh\x00\x00"])
with open("func.dll","rb+") as f:
    patched = f.read().replace(bash, sh)
    f.seek(0)
    f.write(patched)
    '';
```
