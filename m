From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add package paper-note
Date: Sat, 29 Oct 2022 01:33:43 +0000
Message-ID: <198370.rc1008604115@nixpkgs.nixlore.dev>
In-Reply-To: <198370.patch.f80a0993d035@nixpkgs.nixlore.dev>
References: <198370@nixpkgs.nixlore.dev> <198370.patch.f80a0993d035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198370#discussion_r1008604115
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paper-note/default.nix b/pkgs/applications/office/paper-note/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    ln -s $out/bin/io.posidon.paper $out/bin/paper
> +  '';
> +
> +  meta = with lib; {
> +    description = "Take notes in Markdown";
> +    homepage = "https://posidon.io/paper/";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;

Unless there's something that makes this particular package Linux specific, I'd use platforms.unix instead. In practice this makes ~no difference here, but it seems more correct :)
