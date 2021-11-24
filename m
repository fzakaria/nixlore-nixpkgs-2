From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Wed, 24 Nov 2021 23:01:57 +0000
Message-ID: <147077.c978411092@nixpkgs.nixlore.dev>
In-Reply-To: <147077@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#issuecomment-978411092
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this thing is really complex. could it be simplified with a modified comparison? without having checked it too far, this seems like it'd give the exact sort order you want to apply:
```
if isPrefix a b then false
else if isPrefix b a then true
else lexicalLessThan a b
```
assuming that the paths are short the first two conditions could be folded into a (then local and renamed) lexicalLessThan variant and probably not lose much performance. at that point you could even skip the nestedList generation and binary-search for the last elemend of the current prefix in the update list instead, then recurse on the restricted set. :thinking:
