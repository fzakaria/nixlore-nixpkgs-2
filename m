From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS modules: Add mkSuperOptionAlias and mkForEachSubModule.
Date: Thu, 20 Jan 2022 15:11:59 +0000
Message-ID: <152785.c1017607740@nixpkgs.nixlore.dev>
In-Reply-To: <152785@nixpkgs.nixlore.dev>
References: <152785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152785#issuecomment-1017607740
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO it shouldn't be possible for submodules to modify the super-configuration at all. I.e. it should not be possible for `security.acme.certs` to modify `services.systemd.services`.
> 
> The big problem with the NixOS module system as currently used is that it breaks POLA, i.e. any top-level module can modify anything. For instance, the `postgresql` module can change my window manager settings. So we should move to submodules that have a much more limited scope (e.g. a "system service" submodule type that can declare a systemd unit but can't mess with the global system configuration). But obviously that depends on submodules not being able to modify the parent configuration.

Yes, NixOS breaks [the Principle of Least Priviledges](https://en.wikipedia.org/wiki/Principle_of_least_privilege).
However, I completely disagree on the fact, that removing this feature is beneficial for end users.

The fact that a `security` flag can harden all `services.systemd.services` sounds to me like an appealing feature. If we were to use PoLP, we would limit our-self to only providing self-contained abstractions where users would have to manually forward the each configuration option.

Breaking PoLP gives us the ability to add abstractions and integrations. And today, these 2 are lacking:
 - Integration is completely left behind in NixOS. One will provide a module, but not plug it into other components, the minimal set you will find is that it will register a systemd service. Great⸮ This is what every over distribution provide out there! While for example, each module could provide an nginx/apache backend for all services which are requiring a website to work. No …, let's document that on a website a redo the same mistakes which motivated me to create the module system in the first place … what a shame!
 - Abstraction is also left out of NixOS, the only level of abstractions we have today is to provide installation devices. Great⸮ These already existed a decade ago! In the mean time the community is creating additional forks of NixOS, to provide curated version of it such as [Musnix](https://github.com/musnix/musnix), [Simple NixOS Mailserver](https://gitlab.com/simple-nixos-mailserver/nixos-mailserver) or [SelfPrivacy](https://git.selfprivacy.org/SelfPrivacy/selfprivacy-nixos-config).

Unfortunately, this seems to be a general trend with Nix and NixOS these days, which is to make it good for DevOps but aweful for the rest of the world. Just because the few companies who are paying for making a mess in it only use it for DevOps should not imply that we degrade the experience of everybody else.

So, yes, we could add PoLP and make sure everybody learns about all the settings of everything, and that NixOS become THE super humans distribution who have absolute knowledge of everything, because we are too shy to make integration/abstraction choices.

I understand why DevOps prefer to have PoLP than trusting other developers. One reason is a flaw in how people operate today, which is that they want the latest versions of everything including bugs, but they do not want these bugs to mess-up other things.
 - Not having PoLP implies that we trust each others, we trust that developers are able to curate good settings, we trust that the integrations is well selected.
 - Not having PoLP means that we reduce the cognitive load of our users, with a risk induced by the trust we put in developers of NixOS.
 - Having PoLP implies that we validate every other changes that people are making, and selectively integrate each change at our discretion, even if this means adding more bugs in the process, but these would be our bugs and not others bugs.

At last … if you do not want to live in a world of trust, we can easily add a function to sandbox imported modules, and there would be no need for adding PoLP in NixOS, nor making another language from scratch … But then you would be in charge of validating every imported options, and risk having inconsistent configurations.

An alternative to having PoLP is to use features provided by the Linux kernel to sandbox applications, such as using hardening flags offered by systemd … if only we have a single flag to toggle that on all systemd services …

My values are towards reducing the cognitive load of NixOS users! Trust has to be part of the equation as I am personally unable to validate the hundred millions lines of code involved in building a running system.
