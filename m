From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmapi: 0.0.13 -> 0.0.15
Date: Thu, 20 May 2021 11:40:34 +0000
Message-ID: <123672.c845015625@nixpkgs.nixlore.dev>
In-Reply-To: <123672@nixpkgs.nixlore.dev>
References: <123672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123672#issuecomment-845015625
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should solves #123665
> 
> How did you end up with those SHA256sums though ?
> Doing the same thing, I ended up with:
> `sha256 = "0ccbn2399jbv9a1vfvvlv0w7g3w5li1kr2w1wng2qrvp4wjpivlf";`
> and
> `vendorSha256 = "05bhkljg581wpb4spp8bwaw9fmy7k2d8j4h93flca9hlqimz8ks8";`

They are the same hash, but you have put it in base32 format, whereas this commit has them in SRI (base64 + header) format (You can convert with the `nix hash to-sri` and `nix hash to-base32` commands). I suppose the reason you're seeing differences is because the PR author is potentially using the experimental version of `nix` - you need to do this to use flakes for instance. I think we're at the point now where we can use SRI hashes without worrying about backwards compatibility.
