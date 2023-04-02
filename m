From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sun, 02 Apr 2023 00:01:50 +0000
Message-ID: <221862.rc1155215172@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1155215172
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/update.mjs b/pkgs/applications/editors/pulsar/update.mjs
> @@ -0,0 +1,84 @@
> [...]
> +
> +    await fs.writeFile('default.nix', newFile);
> +};
> +
> +let currentFile = await fs.readFile('default.nix', 'utf8');
> +let currentVersion = currentFile.match(/version = "(.*)";/)[1];
> +const newVersion = await getLatestVersion();
> +if (currentVersion == newVersion) {

===
