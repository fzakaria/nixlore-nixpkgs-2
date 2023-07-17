From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023-08-02
Date: Mon, 17 Jul 2023 18:41:17 +0000
Message-ID: <240543.c1638678511@nixpkgs.nixlore.dev>
In-Reply-To: <240543@nixpkgs.nixlore.dev>
References: <240543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240543#issuecomment-1638678511
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SebTM  Oops, my bad. Here's the link to my PR: https://github.com/Guekka/nixpkgs/pull/1

It makes vcpkg work in manifest mode, but it would need more work to make manifest work with custom registry. More detail here: https://github.com/microsoft/vcpkg/issues/29585

Basically, vcpkg assumes that the vcpkg root is a clone of the vcpkg repository and tries to checkout different version of itself. Before you could skip that step, but now they enforce it in the name of reproducible builds and is intended by design. ~~I tried matching the baseline version in the configs to the packaged version but vcpkg still tries to do git operations inside its own root directory.~~

It's possible to fix the issue completely it seems. You can either ask vcpkg for a builtin baseline, or a git baseline. Using a git baseline makes vcpkg download the ports using a specific git commit from their own repo instead of checking out a local version. Using a config such as this one makes it work:

```js
"default-registry": {
  "kind": "git",
  "repository": "https://github.com/microsoft/vcpkg",
  "baseline": "f6a5d4e8eb7476b8d7fc12a56dff300c1c986131"
},
```
