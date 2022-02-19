From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puredata: 0.50-2 -> 0.52-1
Date: Sat, 19 Feb 2022 23:06:55 +0000
Message-ID: <160889.c1046121174@nixpkgs.nixlore.dev>
In-Reply-To: <160889@nixpkgs.nixlore.dev>
References: <160889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160889#issuecomment-1046121174
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also `cyclone`

```
gcc -DPD -I "/nix/store/cacd4fcv1l0lg6b1ydc3ymwqmawdq7md-puredata-0.52-1/include/pd" -DUNIX  -fPIC -Ishared -DHAVE_STRUCT_TIMESPEC -Wall -Wextra -Wshadow -Winline -Wstrict-aliasing -O3 -ffast-math -funroll-loops -fomit-frame-pointer -march=core2 -mfpmath=sse -msse -msse2 -msse3 -o cyclone_src/binaries/control/grab.o -c cyclone_s>
In file included from cyclone_src/binaries/control/grab.c:7:
shared/magicbit.h:8:17: error: conflicting types for 'obj_findsignalscalar'
    8 | EXTERN t_float *obj_findsignalscalar(t_object *x, int m);
      |                 ^~~~~~~~~~~~~~~~~~~~
In file included from shared/unstable/pd_imp.h:10,
                 from cyclone_src/binaries/control/grab.c:6:
/nix/store/cacd4fcv1l0lg6b1ydc3ymwqmawdq7md-puredata-0.52-1/include/pd/m_imp.h:88:17: note: previous declaration of 'obj_findsignalscalar' was here
   88 | EXTERN t_float *obj_findsignalscalar(const t_object *x, int m);
      |                 ^~~~~~~~~~~~~~~~~~~~
```

edit: more useful extract
