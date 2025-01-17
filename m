From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request: `pkgs.formats.kdl` to support applications adopting KDL config language
Date: Fri, 17 Jan 2025 17:39:50 +0000
Message-ID: <198655.c2598869974@nixpkgs.nixlore.dev>
In-Reply-To: <198655@nixpkgs.nixlore.dev>
References: <198655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198655#issuecomment-2598869974
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While making everything a list certainly works, it also makes module merging completely useless. For example, merging two

```kdl
thermal-paste "NT-H1" amount="3.5g" {
    description "it tastes nice :)"
}
```

results in
```kdl
thermal-paste "NT-H1" amount="3.5g" {
    description "it tastes nice :)"
}
thermal-paste "NT-H1" amount="3.5g" {
    description "it tastes nice :)"
}
```

instead of 

```kdl
thermal-paste "NT-H1" amount="3.5g" {
    description "it tastes nice :)" "it tastes nice :)"
}
```

I would rather want something less generic than something useless
