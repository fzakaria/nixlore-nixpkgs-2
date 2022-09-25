From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appflowy: 0.0.4 -> 0.0.6.2
Date: Sun, 25 Sep 2022 18:55:54 +0000
Message-ID: <192921.r1119440417@nixpkgs.nixlore.dev>
In-Reply-To: <192921@nixpkgs.nixlore.dev>
References: <192921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192921#pullrequestreview-1119440417
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to find a way to alias a lib to a new name, appflowy require the `libkeybinder-3.0.so.0` lib, but the nix dependency provided by the [`keybinder`](https://search.nixos.org/packages?channel=22.05&from=0&size=50&sort=relevance&type=packages&query=libkeybinder) package is called `libkeybinder.so.0`

Error message from `nix-build -A appflowy`
```
error: auto-patchelf could not satisfy dependency libkeybinder-3.0.so.0 wanted by /nix/store/nlp3bqba3cq7a8j0nszff62qnbqqnxyj-appflowy-0.0.5.2/opt/lib/libhotkey_manager_plugin.so
```

**EDIT:** I find the issue, i just replace the `keybinder` package by `keybinder3`
