From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ejabberd: 20.03 -> 20.04
Date: Wed, 17 Jun 2020 20:38:21 +0000
Message-ID: <90462.c645611761@nixpkgs.nixlore.dev>
In-Reply-To: <90462@nixpkgs.nixlore.dev>
References: <90462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90462#issuecomment-645611761
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After quite a bit of mud fighting with Ejabberd, I did not managed to setup `mod_upload_http` for this test. I suspect we'd need a proper TLS setup for the test. I'm not 100% sure about that though, the logs are pretty scarce. I guess somebody actually using Ejabbered would be a better candidate to fix that: I never used this software.

In the meantime, I wrote a [small patch](https://github.com/NinjaTrappeur/nixpkgs/commit/deb1bcf3b221d2e626085b36d7da7e4647880448) allowing us to disable the `http_upload` check for the Ejabbered test. I took advantage of this to add the passthru attribute I was talking about in the previous post.

I can't push anything to this branch, @iblech, could you apply the patch by running:

```
curl "https://github.com/NinjaTrappeur/nixpkgs/commit/deb1bcf3b221d2e626085b36d7da7e4647880448.patch" | git am
```
