From: "c3lphie" <c3lphie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Thu, 02 Nov 2023 21:23:07 +0000
Message-ID: <230623.c1791556692@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-1791556692
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be beneficial to have it set up as a service right?
Especially for managing multiple servers.

I'm imagining something like this for agents:
```
{
services.wazuh = {
   type = "agent";
   manager = "10.10.13.37";
};
}
```

And likewise for managers:
```
{
services.wazuh = {
   type = "manager";
   settings = {
        ....
   };
};
}
```

I don't have a whole lot of experience packaging stuff for nix yet, but will try and play around with it when i find the time as it a software suite i would love in my homelab.
If anyone with more experience packaging stuff for nix, that would either take the lead or be a sparring partner for a newcomer it would be very appriciated.
