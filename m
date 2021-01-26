From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Tue, 26 Jan 2021 18:19:32 +0000
Message-ID: <108598.c767733911@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-767733911
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is to install Steam through Flatpak and then use the FlatHub community build of Proton:

https://github.com/flathub/com.valvesoftware.Steam.CompatibilityTool.Proton#installation

I don't think any of my games require such a new Proton, but at least they seem to work fine this way. Steps for convenience:

1. Enable `services.flatpak.enable` in your NixOS configuration.
2. `flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo`
3. `flatpak install flathub com.valvesoftware.Steam`
4. `flatpak install com.valvesoftware.Steam.CompatibilityTool.Proton`
5. `flatpak run com.valvesoftware.Steam`
