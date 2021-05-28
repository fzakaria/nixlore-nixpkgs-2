From: "yannickloth" <yannickloth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a package for SoftMaker Office 2018
Date: Fri, 28 May 2021 13:22:50 +0000
Message-ID: <124592.c850415853@nixpkgs.nixlore.dev>
In-Reply-To: <124592@nixpkgs.nixlore.dev>
References: <124592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124592#issuecomment-850415853
X-GitHub-Login: yannickloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Indeed first PR =)

I didn't know about using overrides inside the configuration.nix file, thanks for the tip.


### Regarding your justification
Is NixOS committed to only allow into nixpkgs software that is up-to-date? Is there some policy about this, or is it just the usual practice?
In the end, providing a nix package as a simple (and standard) installation means or allowing to install the same software using overrides leads to the same situation: the same software is installed on the user's system.
Also, with a specific package for a given edition of the office suite, it is possible to install multiple editions in parallel. Is this still possible and easy using the override mechanism?

I think that given the fact that users have to buy a license to use a specific edition of SoftMaker Office (and any version of that edition), one cannot just expect that people all use the latest version only. Why would the maintainers expect that everyone just uses the last version? Expecting users of nix to override package configuration is not quite user-friendly, especially given the fact that it is not complex to maintain an additional package for each past edition.

Is it possible to install multiple overridden editions of the same package ? Would it work if the ${pname} and ${suitename} contained the ${edition} in their value?

To me, each edition is actually another application, which I would prefer to be able to install in parallel if I wanted to.
In order to be as explicit as possible about the version installed, I would at least add the `${edition}` value into the `${pname}` and the `${suiteName}` in the _softmaker-office.nix_ file.

### Regarding security
Wouldn't it be more beneficial to have a mechanism to mark such packages as deprecated/unsupported/unsecure and have the nix package installer mention it and ask for confirmation before installing?

If you have some link where similar discussion has already taken place, please don't hesitate to share it with me.

### Regarding the override
The following seems to work, I had to replace the hash entry with the sha256 entry:

```nix
environment = {
    systemPackages = with pkgs; [
        (softmaker-office.override {
            officeVersion = {
                edition = "2018";
                version = "982";
                sha256 = "A45q/irWxKTLszyd7Rv56WeqkwHtWg4zY9YVxqA/KmQ=";
             };
         })
    ];
};
```
