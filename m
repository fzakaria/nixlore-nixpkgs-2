From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.uwsgi not creating runDir directory
Date: Sun, 24 Jan 2021 22:11:44 +0000
Message-ID: <110691.c766441506@nixpkgs.nixlore.dev>
In-Reply-To: <110691@nixpkgs.nixlore.dev>
References: <110691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110691#issuecomment-766441506
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your statement is conditionally true: the directory is created if the value of `runDir` is left as the default value. The `description` of the `runDir` option needs to be updated to read something similar to [this](https://search.nixos.org/options?channel=unstable&show=services.mpd.dataDir&from=0&size=50&sort=relevance&query=services.mpd.dataDir). Maybe:

```
The directory in which uWSGI communication sockets are created. If left as the default value this directory will automatically be created on system activation, otherwise the sysadmin is responsible for ensuring the directory exists with appropriate ownership and permissions. 
```

How does that sound @rnhmjoj?
