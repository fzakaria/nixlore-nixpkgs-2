From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize CUDA arch's/compute capabilities
Date: Tue, 05 Apr 2022 06:03:05 +0000
Message-ID: <163700.c1088301386@nixpkgs.nixlore.dev>
In-Reply-To: <163700@nixpkgs.nixlore.dev>
References: <163700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163700#issuecomment-1088301386
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following was shared via Matrix https://arnon.dk/matching-sm-architectures-arch-and-gencode-for-various-nvidia-cards/.

I imagine we will have an attribute set connecting arch and supported cuda versions. We can then have several functions for generating sets looking like
```
{
  arch = "30";
  gencode = [ ... ];
}
```

One function computes given a cuda version the oldest compatible architecture and generates code for that arch and up for maximum compatibility. This we would then use as default. Then, there could be a function for generating gencode for a specific arch only for maximum performance, etc.
