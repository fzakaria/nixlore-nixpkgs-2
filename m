From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `erlang` always wants to update to odbc version
Date: Sun, 26 Sep 2021 12:44:22 +0000
Message-ID: <139473.c927300415@nixpkgs.nixlore.dev>
In-Reply-To: <139473@nixpkgs.nixlore.dev>
References: <139473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139473#issuecomment-927300415
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[nix-env documentation](https://nixos.org/manual/nix/unstable/command-ref/nix-env.html#versions) says the following
```
The versions are compared by splitting them into contiguous components of numbers and letters. E.g., 3.3.1pre5 is split into [3, 3, 1, "pre", 5]. These lists are then compared lexicographically (from left to right). Corresponding components a and b are compared as follows. If they are both numbers, integer comparison is used. If a is an empty string and b is a number, a is considered less than b. The special string component pre (for pre-release) is considered to be less than other components. String components are considered less than number components. Otherwise, they are compared lexicographically (i.e., using case-sensitive string comparison).
```

it looks that erlang has the following code
```
  name = "${baseName}-${version}"
    + optionalString javacSupport "-javac"
    + optionalString odbcSupport "-odbc";
```

it seems to me that it's mistakingly understanding the suffix as part of the version.

the fix is probably
```
name = "${baseName}${optionalString javacSupport "_javac"}${optionalString odbcSupport "_odbc"}-${version}";
```
to have something more like `erlang-odbc-24.0.6`

I should have some time to have a look at this tomrrow (if no one else beats me to it :-).
If anybody thinks that this fix is wrong, feel free to comment on this issue.

On a completely different note Sidharth your blog was interesting! If you liked kakoune, have you checked out [helix](github.com/helix-editor/helix) ? it's in rust, so you might like it, and it's based off the same principles.
if you ever want to add rd to nixos, feel free to tag me on a PR (not saying that you should, just in case you ever want to).
