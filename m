From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Tue, 23 Aug 2022 14:31:45 +0000
Message-ID: <137003.rc952706852@nixpkgs.nixlore.dev>
In-Reply-To: <137003.patch.767e3dab380e@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.patch.767e3dab380e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r952706852
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -265,14 +278,21 @@ in
> [...]
> +        secrets =
> +          [ "jicofo-component-secret"
> +            "jicofo-user-secret"
> +            "jibri-auth-secret"
> +            "jibri-recorder-secret"
> +            "jigasi-user-secret"
> +            "jigasi-component-secret"
> +          ] ++ (optional (cfg.videobridge.passwordFile == null) "videobridge-secret");

When this PR branch is rebased to master there will be a merge conflict in this file. I believe it is primarily because of this recent commit implementing some of the same updates you did for the PR, but in a different way: https://github.com/NixOS/nixpkgs/commit/aea940da63c27f503915a5ca44cbb9eddf2674f6 
As part of the rebase for my transcription branch, this is how I modified your commit to merge the two versions: https://github.com/cleeyv/nixpkgs/commit/7778f69c0bb323e7cae7caf3581da7a633bd8962
