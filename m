From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: Stop prefixing PATH with kubernetes-helm
Date: Sat, 06 Nov 2021 14:42:22 +0000
Message-ID: <144863.c962461533@nixpkgs.nixlore.dev>
In-Reply-To: <144863@nixpkgs.nixlore.dev>
References: <144863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144863#issuecomment-962461533
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't feel right. There's nothing guaranteeing `postInstall` will contain something else in the future.

I think the right call here would be to simply stop prefixing PATH with `kubernetes-helm` - and `helmfile` would pick the correct `helm` from `$PATH` if present.
