From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Wed, 27 Apr 2022 14:19:35 +0000
Message-ID: <118661.c1111062125@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-1111062125
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the `ISMERGE` jq query does return "true" for the latest false positive

```
λ cat data.json| jq -r '.[] | select(.merge_commit_sha == "24a9d6b163629148cbb546f4c0c0204ee7bde6bf") | any'
true
```

I imagine there is some kind of issue in querying the commit too quickly? Maybe we could put a healthy sleep on it, I don't think there's any need to rush this particular action since it only runs on master and release
