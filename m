From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Sun, 11 Dec 2022 14:49:51 +0000
Message-ID: <205584.c1345574283@nixpkgs.nixlore.dev>
In-Reply-To: <205584@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#issuecomment-1345574283
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Sun 11 Dec 2022, Weijia Wang wrote:
> 
> @ninjin I uploaded the test log [here](https://gist.github.com/wegank/79e4dc0a4ff7fa824c32fd6533a3bf8e). I don't see any major issue with numerical functions in 1.18, since all linear algebra tests pass. Also, the first error actually comes from `download`.

Thank you, in summary:

    Test Summary:                             |     Pass  Fail  Error  Broken     Total      Time
      Overall                                 | 40353087     8     52  352660  40705807  31m27.3s
        download                              |                     1                 1      4.4s
        LibGit2/libgit2                       |      123           10               133     27.8s
        Artifacts                             |                     1                 1      3.2s
        Downloads                             |       64     8     36               108     17.6s
        LazyArtifacts                         |                     1                 1      1.2s
        LibCURL                               |        4            2                 6      2.1s
        InteractiveUtils                      |      257            1               258     12.8s

I am still perplexed why these are passing on Linux. How are things looking for x86_64-darwin?

In general, it is better to disable tests that we know we can safely disable [1]. That way we will not accidentally merge a PR with more severe failures in the future.

[1]: https://github.com/NixOS/nixpkgs/blob/7a92e1e42601b88762b87b0a9dd29b58f2a1086f/pkgs/development/compilers/julia/1.8-bin.nix#L27-L32

On Sun 11 Dec 2022, Weijia Wang wrote:
> 
> I don't think this is the case. #181772 also included a patch for this.

Fair, but then why are they not running for Linux? Or are they running and passing?
