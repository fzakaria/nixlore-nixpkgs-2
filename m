From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Tue, 24 May 2022 12:04:21 +0000
Message-ID: <120352.c1135830334@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-1135830334
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, cherry-picking commit f7d6d3a is the right solution for the glib2 issues; we have done a similar hack for the v17_beta build for Ubuntu 22.04 as well.  To your questions:

1) Dependencies are not that strict.  If there are hard requirements, I do try to remember to add it in the commit message when upgrading the vendor/ git submodules.  Otherwise, it is `configure.ac` which normally sets the other build-time dependencies.  A don't think there will be any issues using ASIO 1.16.1.  And in v18_beta, the asio submodule is updated to v1.22.1 as well.

2) For the vendor/ based dependencies, it typically breaks during build time, as that is build time dependencies.  For the dependencies which is linked (typically, detected via `configure.ac`), it normally doesn't build as well if the API changes.  If you install a pre-built binary, the dependencies must match the `.so` files (typically handled by the libtool versioning scheme).  In that case, it won't run at all.  As with all software linked to third-party libraries, there is of course possibilities of runtime breakage due to bugs in certain library versions.  OpenVPN 3 Linux isn't that much different here.

3)  The current bash-completion script should work fine with zsh.  But I do take patches with further improvements or additional shells (like fish) :wink: .  From the `openvpn3` bash-completion script:
     ```
     #         Also works with zsh after loading bascomphinit
     #         (autoload -U +X bashcompinit && bashcompinit)
     ```

There has not been any dumb questions here.  You're doing exactly what's expected of any kind of open source project involvement.  I'm also not a NixOS user, so I don't grasp all those details.  But I know Linux very well and has been involved in the OpenVPN project for a very long time, so that's the expertise I can bring to the table.
