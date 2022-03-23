From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: pin config file to known path
Date: Wed, 23 Mar 2022 09:48:49 +0000
Message-ID: <165326.rc833058516@nixpkgs.nixlore.dev>
In-Reply-To: <165326.rc832978664@nixpkgs.nixlore.dev>
References: <165326@nixpkgs.nixlore.dev> <165326.rc832978664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165326#discussion_r833058516
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -211,7 +213,7 @@ in
>          wantedBy = [ "multi-user.target" ];
>  
>          serviceConfig =
> -          { ExecStart = "${pkgs.hostapd}/bin/hostapd ${configFile}";
> +          { ExecStart = "${pkgs.hostapd}/bin/hostapd /etc/hostapd/hostapd.conf";

exposing things in `/etc` that needn't be there for technical reasons (eg because a client needs access to a shared config) can introduce non-reproducibility and other odd effects in ways that are not obvious. imagine a service that can optionally read the hostapd config file when it's present and act on its contents. if the config is exposed in `/etc` that service would not be notified of changes on the nixos level, which can in turn cause very strange behaviour. it's usually best to expose as little in `/etc` as possible to avoid the possibility of these things entirely. a guideline in the manual that states exactly what is and isn't a good thing to put in `/etc` would certainly be helpful.

that's not to say that being able to easily diff configs isn't a useful thing to do! just that exposing it may not be the best way to do it. (nix-diff itself also isn't a terribly great solution on its own, but it could be a good start. maybe a wrapper script that takes two derivations and a file path, diffs the file path in both, and recursively extracts paths for further diffing? :thinking:)
