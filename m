From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Sun, 26 Sep 2021 14:49:52 +0000
Message-ID: <139222.rc716215400@nixpkgs.nixlore.dev>
In-Reply-To: <139222.rc715627102@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev> <139222.rc715627102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#discussion_r716215400
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/discordchatexporter-cli/default.nix b/pkgs/tools/backup/discordchatexporter-cli/default.nix
> @@ -16,65 +17,12 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    makeWrapper $out/lib/${pname}/DiscordChatExporter.Cli $out/bin/discordchatexporter-cli \
> -      --set DOTNET_ROOT "${dotnetCorePackages.sdk_3_1}"
> -
> -    runHook postInstall
> -  '';
> +  projectFile = "DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj";
> +  dotnet-runtime = dotnetCorePackages.aspnetcore_3_1;

> Why it's changed from sdk_5 to aspnetcore_3_1?

I guess I didn't pay enough attention when converting this package, it should be `dotnetCorePackages.netcore_3_1`. Changing it to that :)

> And can dotnet-sdk and dotnet-runtime have different version? The former is not overrided here.

Yes, this is actually the only way to use this package, as per the [project's readme](https://github.com/Tyrrrz/DiscordChatExporter#building-the-project-locally).
