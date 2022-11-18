From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNpmDeps: allow package-json.lock symlinks
Date: Fri, 18 Nov 2022 11:40:45 +0000
Message-ID: <201731.c1319888935@nixpkgs.nixlore.dev>
In-Reply-To: <201731@nixpkgs.nixlore.dev>
References: <201731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201731#issuecomment-1319888935
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned in https://github.com/NixOS/nixpkgs/pull/200554#discussion_r1026336055, this won't avoid the need to use `patches` for `buildNpmPackage` with projects that don't distribute a package-lock.json with release

However, I think it is probably a better idea to just check existence rather than plain file anyway so this PR looks fine to me if @winterqt is good with it

---

@winterqt, should there be a better way to add a package-lock.json instead of manually making a patch file and passing it in like I have [here](https://github.com/NixOS/nixpkgs/pull/200554/files#diff-f1b776d3605ebc9536241888eacaba11522aaf84927949dec7af966a4afb44d3R51) and [here](https://github.com/NixOS/nixpkgs/pull/200554/files#diff-58ce184ac300922a0f74128e5435015b4ccc517cff4d30926b9bd4b3c19fc85bR14-R17)?

That was what the diagnostic message suggested (and I don't feel strongly either way), but I do admit it feels a bit hacky
