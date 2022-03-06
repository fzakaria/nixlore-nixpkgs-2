From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rhythmbox Python plugins don't work
Date: Sun, 06 Mar 2022 07:10:50 +0000
Message-ID: <140078.c1059909046@nixpkgs.nixlore.dev>
In-Reply-To: <140078@nixpkgs.nixlore.dev>
References: <140078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140078#issuecomment-1059909046
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to take this further by wrapping rhythmbox with `PYTHONPATH` prefix.

```nix
{
  preFixup = ''
    gappsWrapperArgs+=(
      --prefix PYTHONPATH : "${super.python39Packages.pygobject3}/lib/python3.9/site-packages/"
      --prefix PYTHONPATH : "$out/lib/rhythmbox/plugins/"
    )
  '';
}
```
