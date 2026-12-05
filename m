From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers ignore networking.nameservers, even with privateNetwork=true
Date: Sat, 05 Dec 2026 18:08:54 +0000
Message-ID: <162686.c7442870224@nixpkgs.nixlore.dev>
In-Reply-To: <162686@nixpkgs.nixlore.dev>
References: <162686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162686#issuecomment-7442870224
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So piecing together various comments and solutions I found here and on discourse, here is what I came up with
> 
> ```
>         networking = {
>           # nameservers = [ "10.2.0.1" ]; # this is useless in containers with privateNetwok=true
>           useHostResolvConf = lib.mkForce false;
>           # For some reason, the extraConfig does not have the same syntax as the `resolv.conf` file does 
>           resolvconf = {
>                 extraConfig = ''
>                   name_servers=10.2.0.1
>                 '';
>           };
>         };
> ```

Oddly enough I have found that setting `networking.nameservers` _does_ work for me in containers with `privateNetwork = true`, and the resulting /etc/resolv.conf in the container looks the same as yours.  This machine is still on nixos 26.05, I haven't tested this in 26.11 yet to see if it has changed.  Any idea what we might be doing differently?
