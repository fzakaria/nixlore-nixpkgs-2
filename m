From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Fri, 26 Nov 2021 18:25:13 +0000
Message-ID: <147077.c980262128@nixpkgs.nixlore.dev>
In-Reply-To: <147077@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#issuecomment-980262128
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae Still not exactly sure what you mean. Here is a sorted list using the current ordering:
```
[
 [ ]
 [ "a" ]
 [ "a" "x" ]
 [ "a" "y" ]
 [ "b" ]
 [ "b" "x" ]
 [ "b" "y" ]
]
```

Do you mean to have an ordering like
```
[
 [ "a" "x" ]
 [ "a" "y" ]
 [ "a" ]
 [ "b" "x" ]
 [ "b" "y" ]
 [ "b" ]
 [ ]
]
```

instead? So like, sorting as if non-existing elements were larger than any existing ones (in comparison to lexicographic ordering, which treats non-existing elements as if they were smaller than any existing ones).

If so, I don't know how that would simplify anything, it would just inverse some operations
