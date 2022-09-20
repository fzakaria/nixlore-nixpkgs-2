From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluemail: init at 1.131.4-1795
Date: Tue, 20 Sep 2022 14:56:31 +0000
Message-ID: <154284.rc975479778@nixpkgs.nixlore.dev>
In-Reply-To: <154284.rc783278012@nixpkgs.nixlore.dev>
References: <154284@nixpkgs.nixlore.dev> <154284.rc783278012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154284#discussion_r975479778
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/bluemail/default.nix b/pkgs/applications/networking/mailreaders/bluemail/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, libxshmfence }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bluemail";
> +  version = "1.1.119";
> +
> +  src = fetchurl {
> +    url = "https://download.bluemail.me/BlueMail/deb/BlueMail.deb";

The snap version is usually more up-to-date and has a static link with a revision number.
You can get relevant information for the newest version with the following command:
`curl -H 'X-Ubuntu-Series: 16' https://api.snapcraft.io/api/v1/snaps/details/bluemail | jq '.version,.anon_download_url,.revision' -r`
The download link will usually look something like this:
`https://api.snapcraft.io/api/v1/snaps/download/ZVlj0qw0GOFd5JgTfL8kk2Y5eIG1IpiH_${revision}.snap`
This whole procedure has been done for the Spotify nix package as well, so maybe it can serve as a good reference.

I searched hard and couldn't find solutions for the deb and rpm packages.
