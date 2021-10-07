From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Thu, 07 Oct 2021 14:42:22 +0000
Message-ID: <140701.c937860960@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-937860960
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada from my point of view there are multiple use cases that have really different requirements:

- Third party repositories
  For CI on third party repositories, importing a yarn.lock file must "just work" without extra steps.
  We can use builtins.fetchGit and IFD. We don't have to care about the eval time so much.
  This is where your yarn.lock parser would be useful.

- Nixpkgs
  Here we can do extra steps with internet access manually or as part of an update script. We only package a new release every so often.
  But we have to be careful with eval time, size of files added to Nix repository and we can not use builtins.fetchGit or IFD.

So in my opinion it's really nice to have a yarn.lock parser in pure Nix, but right now it's useless _for packaging stuff in nixpkgs_, because it would have worse evaluation time than pre-converted yarn.nix files, and would still need to check in big yarn.lock files to nixpkgs.
This may look different in the future, depending on how recursive Nix will work.

@roberth I'm not sure if I understand your other comments

> > Yarn will do it afterwards anyways, but better catch it earlier.
> 
> Is this part of the FOD? Otherwise it's ineffective.

I don't understand why it would be ineffective to check outside of the FOD if the FOD generated some nonsense offline cache, but anyways this is solved now: It will exit immediately if one download fails or gives the wrong hash.

> > We might want to check the hash of tarballs we downloaded.
> 
> If you check early, you can retry. Also failing early is helpful when fetchYarnDeps takes a long time. It'd be bad when downloads are failing slowly, because that could make the fetcher take a very very long time to fail. It's also irresponsible from a distributed systems perspective. If the load is too high and a service starts to fail, clients should back off. The only (responsible) thing we can do is fail early.

Again, solved by checking hashes and exiting

> > Maybe add the yarn.lock file to the output
> 
> This is convenient but adds the risk of minute changes to the lockfile to break the FOD, in a way we can't detect, because we don't have a hash for the lock file. It does not make the FOD more powerful, so I recommend to wire that file into the build independently of the FOD.
> Granted, in many cases you could probable guarantee that it does not change by itself but that doesn't take into account the human factor. We do need to update dependencies and expressions every now and then, which shouldn't require a deeper understanding of this fetcher than necessary.

This is how it's supposed to work:
![screenshot2](https://user-images.githubusercontent.com/86169957/136406674-6c971b55-2270-439a-b0d0-3832b51e5df5.png)
I assume that we will use the same yarn.lock source for fetchYarnSource and the main drv.

The risk I am talking about is: Someone updates the src, but forgets to update the FOD hash. It will not attempt to build the FOD again, because the output for the old FOD hash is cached. No check _in the FOD_ could help against this, because it would simply not be run.

![screenshot2](https://user-images.githubusercontent.com/86169957/136406932-bc121458-83fb-4754-817f-5c18c478d6f9.png)

The question I am asking is: Do we need additional protection from this like fetchCargoTarball has?
Currently it will only fail if yarn fails because the offlineCache does not have all the resources it needs. But for example if one dependency is removed from yarn.lock, there could be an invisible breakage because the old offlineCache is still sufficient to perform the main build, and it is still in the binary cache.
