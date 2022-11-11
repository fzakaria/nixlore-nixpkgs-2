From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Fri, 11 Nov 2022 16:48:13 +0000
Message-ID: <200718.c1311938066@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1311938066
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Relative paths are needed on a very basic level of just appending path components, e.g.

```
join [ "/foo/bar" "baz/qux" ]
== "/foo/bar/baz/qux"
```

should work, the second element is a relative path. And the opposite:

```
split "/foo/bar"
== [ "/" "foo" "bar" ]
```

outputs relative paths. Another case is for your source combinators, where you want to pass a subpath via e.g. `./foo/bar`, which then gets converted to an absolute path by Nix. To get back the relative path you need to

```
relativeTo ./. ./foo/bar
== "foo/bar"
```

That's like your `absolutePathComponentsBetween` function.

Regarding `..`, I'm not yet sure whether that should be supported at all (should it throw an error or be ignored?). See the document for arguments for/against it. The safer default would be to throw an error at least for now.
