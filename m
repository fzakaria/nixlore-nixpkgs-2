From: "vst" <vst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to run containers
Date: Sat, 22 Jul 2023 09:21:46 +0000
Message-ID: <244159.c1646539906@nixpkgs.nixlore.dev>
In-Reply-To: <244159@nixpkgs.nixlore.dev>
References: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159#issuecomment-1646539906
X-GitHub-Login: vst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated my nixos-23.05 channel that is supposed to have received backported fix by now:

https://nixpk.gs/pr-tracker.html?pr=244310

However, I still get the same error. I may be missing something, though.

Currently, I am using the (not) so yummy hack to soothe the pain:

```sh
docker context create localhost --docker "host=ssh://localhost"
```

.., and then:

```sh
docker --context localhost run -it hello-world
```
