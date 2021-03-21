From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] traefik: 2.2.8 -> 2.4.6
Date: Sun, 21 Mar 2021 17:40:26 +0000
Message-ID: <116942.c803629948@nixpkgs.nixlore.dev>
In-Reply-To: <116942@nixpkgs.nixlore.dev>
References: <116942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116942#issuecomment-803629948
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's possible to get away with applying the patch:

```

  patches = [
    (fetchpatch {
      name = "CVE-2021-27375.patch";
      url = "https://github.com/traefik/traefik/commit/bae28c5f5717ea3a80423f107fefe6948c14b7cd.patch";
      sha256 = "0gbygblzc6l0rywznbl6in2h5mjk5d0x0aq6pqgag2vrjbyk9kfi";
    })
  ];
```

builds for me, even if I enable the tests (unsure why they're disabled). And I'm fairly confident the fix is applied because the patch includes a test for the issue.
