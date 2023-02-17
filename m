From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hardening flags: add `FORTIFY_SOURCE=3` support
Date: Fri, 17 Feb 2023 22:39:02 +0000
Message-ID: <212498.c1435357971@nixpkgs.nixlore.dev>
In-Reply-To: <212498@nixpkgs.nixlore.dev>
References: <212498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212498#issuecomment-1435357971
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not bisect precisely but I have a strong suspiction it's fortify. `libomxil-bellagio` fails to build in `staging` (due to a legitimate stack overflow) as a:

```
$ nix build --no-link -f. -L libomxil-bellagio
...
libomxil-bellagio> omx_base_component.c: In function 'omx_base_component_GetComponentVersion':
libomxil-bellagio> omx_base_component.c:830:3: error: 'memcpy' reading 72 bytes from a region of size 24 [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overread-Werror=stringop-overread8;;]
libomxil-bellagio>   830 |   memcpy(*pComponentUUID, uuid, 3*sizeof(uuid));
libomxil-bellagio>       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
