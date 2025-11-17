From: "jpentland" <jpentland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request: `pkgs.formats.kdl` to support applications adopting KDL config language
Date: Mon, 17 Nov 2025 14:25:27 +0000
Message-ID: <198655.c3542122839@nixpkgs.nixlore.dev>
In-Reply-To: <198655@nixpkgs.nixlore.dev>
References: <198655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198655#issuecomment-3542122839
X-GitHub-Login: jpentland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest something slightly different, e.g:

```
{
    thermal-paste = {
        _arguments = [ "NT-H1" ];
        _properties.amount = "3.5g";
        description._arguments = "it tastes nice :)";
    }
}
```

To me this simplifies things a bit in cases where there are no arguments or properties:
```
{
    example.size = 5;
}
```

Would result in:

```
example {
    size = 5
}

```

For cases where there are multiples of the same entry a list can be used:

```
{
    example = [
        ({size = 5;})
        ({size = 6;})
    ];
}
```

Would result in:

```
example {
    size = 5
}
example {
    size = 6
}
```

Nodes with no properties or arguments can be set to null:

```
{
    example.child = null
}
```

Would result in:

```
example {
    child
}
```

Ordering in KDL is also important, and so there could also be a priority field:

```
{
    parent = {
        firstChild._priority = 0;
        secondChild = null:
    }
}
```

Would result in:

```
parent {
    firstEntry
    secondEntry
}
```

And not:

```
parent {
    secondEntry
    firstEntry
}
```

Of course, you might want to provide a workaround for the case where a field in KDL actually needs to begin with an underscore.
