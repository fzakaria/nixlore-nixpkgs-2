From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: 0.12.0 -> 0.12.2
Date: Fri, 02 Sep 2022 16:39:20 +0000
Message-ID: <179088.c1235706822@nixpkgs.nixlore.dev>
In-Reply-To: <179088@nixpkgs.nixlore.dev>
References: <179088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179088#issuecomment-1235706822
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have played a bit around with the mentioned commit, from upstream. Looks fine for me so far.
Also the values seems to default back to empty, when not given on compile, which is also nice, as we dont have to change things there.
So we just have to decide if we want to wait for a next release.
In case someone wants to already use that, i have that in my flake (hopefully that version does follow RFC107, a unstable-date does conflict with the knownVulnerabilities)
 

```nix
[...]
  pname = "NoiseTorch";
  version = "0.12.2.pre+date=2022-08-11";

  src = fetchFromGitHub {
    owner = "noisetorch";
    repo = pname;
    rev = "2792a642b8c483475d78518a0c148e5f68eb980b";
    sha256 = "sha256-mtGTa3jH7QR9RU6Gy9An7EX+B7ZM/+9EzlhBPxeQ/4M=";
    fetchSubmodules = true;
  };
[...]
```
