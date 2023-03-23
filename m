From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mfc5890cn{lpr,cupswrapper}: init
Date: Thu, 23 Mar 2023 15:12:12 +0000
Message-ID: <221924.rc1146352114@nixpkgs.nixlore.dev>
In-Reply-To: <221924.patch.38ac9d077aab@nixpkgs.nixlore.dev>
References: <221924@nixpkgs.nixlore.dev> <221924.patch.38ac9d077aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221924#discussion_r1146352114
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfc5890cncupswrapper/default.nix b/pkgs/misc/cups/drivers/mfc5890cncupswrapper/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    mkdir -p $out/share/cups/model
> +    ln $out/usr/lib64/cups/filter/brlpdwrappermfc5890cn $out/lib/cups/filter
> +    ln $dir/cupswrapper/cupswrappermfc5890cn $out/lib/cups/filter
> +    ln $out/usr/share/ppd/brmfc5890cn.ppd $out/share/cups/model
> +    '';
> +
> +  meta = with lib; {
> +    description = "Brother MFC-5890CN CUPS wrapper driver. Use the connection string 'lpd://\${IP_ADDRESS}/binary_p1' when connecting to this printer via the network.";

```suggestion
    description = "Brother MFC-5890CN CUPS wrapper driver. Use the connection string 'lpd://\${IP_ADDRESS}/binary_p1' when connecting to this printer via the network.";
```

I think the advice on how to use it is better kept as part of the `longDescription`.
