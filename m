From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Thu, 22 Apr 2021 14:16:12 +0000
Message-ID: <119628.c824881050@nixpkgs.nixlore.dev>
In-Reply-To: <119628@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#issuecomment-824881050
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't have to be a Python developer to maintain Python packages. I maintain some Rust packages but in my life I have probably written 2000 lines of Rust code, thus I'm not sure if that even puts me in the "beginner group".  

We are almost there. The heavy lifting is done. What's left is partially the part for Home Assistant.

For Home Assistant dependencies it's a three steps process: 

- Add Python packages
- Run `./pkgs/servers/home-assistant/parse-requirements.py` to get the dependency tracking (`component-packages`) updated
- Enable Home Assistant's tests for the integration if possible. 

As step 2 and 3 are not related to the Python module itself we put them in separate commits. This gets us three commits to keep the changes small and the option to fast revert if we need to. E.g., Home Assistant dependencies may be removed but this doesn't mean that we want to remove the package itself. Or the tests start to fail.
