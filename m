From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: build-support.dockerTools: fix `buildTools` not inheriting configs from `fromImage`
Date: Sat, 06 Feb 2021 13:26:56 +0000
Message-ID: <112105.c774477423@nixpkgs.nixlore.dev>
In-Reply-To: <112105@nixpkgs.nixlore.dev>
References: <112105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112105#issuecomment-774477423
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked at that, however that is not how the manifest looks in general for Docker, if you just unpack a image. I might be doing it wrong, however what we read etc. looks like this 

```json
[
    {
        "Config": "75b0df7cb496aa9a65ae208f3eb08fe6f97415c44509461be2761ff819d121bc.json",
        "RepoTags": [
            "img1:latest"
        ],
        "Layers": [
            "bab8c82687797da6af15c9045d34c44a7b5330eb49a34f982f7836db6d82eac4/layer.tar"
        ]
    }
]
```

And yes, 100% needs some tests added to it.
