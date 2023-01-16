From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Mon, 16 Jan 2023 22:43:27 +0000
Message-ID: <208023.c1384638198@nixpkgs.nixlore.dev>
In-Reply-To: <208023@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#issuecomment-1384638198
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this to build by removing `pythonRelaxDepsHook` and patching `pyproject.toml` list this:

```
postPatch = ''
  substituteInPlace pyproject.toml \
    --replace "Send2Trash == 1.8.0" "Send2Trash >= 1.8.0"
'';
```

`tuifimanager` seems to specify the dependency in multiple places so maybe that is confusing `pythonRelaxDepsHook`.
