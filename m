From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mattermost service: how to specify secrets?
Date: Mon, 15 Mar 2021 16:34:20 +0000
Message-ID: <116421.c799562890@nixpkgs.nixlore.dev>
In-Reply-To: <116421@nixpkgs.nixlore.dev>
References: <116421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116421#issuecomment-799562890
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will probably have to set mutableConfig to true and add secrets through the console. Other nixos modules have started copying config files to the service's data directory using `envsubst`, which will look for all variables referenced in a file and replace with the relevant environment variable. So you can set secrets using systemd's EnvironmentFiles which won't be in the nix store, and reference them within config files. 
But the mattermost module doesn't do this. So the best current option with the current module is to set secrets imperatively. Optimally, the module would be changed to allow for setting declarative secrets.
