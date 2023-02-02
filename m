From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/make-options-doc: replace xslt with python where possible, remove olinkdb
Date: Thu, 02 Feb 2023 19:40:34 +0000
Message-ID: <212289.c1414270487@nixpkgs.nixlore.dev>
In-Reply-To: <212289@nixpkgs.nixlore.dev>
References: <212289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212289#issuecomment-1414270487
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
- json.dump(convertMD(unpivot(options)), fp=sys.stdout)
+ json.dump(unpivot(options), fp=sys.stdout)
```

@pennae, this is a breaking change for the commonmark and asciidoc generators. Much like the docbook generator, these worked on the expectation that all of the markdown in `optionsJSON` would be pre-rendered.

Now that the markdown machinery is in the docbook generator, could we merge all three generators into one?
