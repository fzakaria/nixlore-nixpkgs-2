From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jitsi-meet / jicofo uses old config file sip-communicator.properties (breaks secure domain auth)
Date: Wed, 25 Oct 2023 23:15:44 +0000
Message-ID: <141641.c1780184369@nixpkgs.nixlore.dev>
In-Reply-To: <141641@nixpkgs.nixlore.dev>
References: <141641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141641#issuecomment-1780184369
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue appears to have been resolved in the mean time. There is now a merged `services.jicofo.config` key that contains the new-style Jicofo configuration and is serialized to HCON/JSON+ as needed.

Getting the secure domain settings to work was still a challenge though, but the following seems to finally work (thanks to the undocumented setting mentione in the [Jitsi Community forms](https://community.jitsi.org/t/authentication-isnt-working/98026/14) by Anton Karlan) – for reasons far beyond comprehension you also need to set `services.jicofo.config.jicofo.xmpp.client.client-proxy` to `"focus.${hostName}"` to get it work:
```nix
{ config, pkgs, lib, ... }:

let
        hostName = "<your_hostname_ here>";
in {
        services.jitsi-meet = {
                enable = true;
                hostName = hostName;

                # Client-side Jitsi Meet configuration
                config = {
                        hosts = {
                                # Allow anonymous guests to join rooms created by authenticated
                                # users ahead-of-time (part of Secure Domain authentication)
                                anonymousdomain = "guest.${hostName}";
                        };
                };
        };

        # Container NAT configuration for Jitsi VideoBridge (which needs to know the public IP addresses)
        services.jitsi-videobridge.extraProperties = {
                "org.ice4j.ice.harvest.STUN_MAPPING_HARVESTER_ADDRESSES" = "meet-jit-si-turnrelay.jitsi.net:443,stunserver.stunprotocol.org:3478,stun.framasoft.org:3478";

        # Secure Domain user authentication part 1: Prosody configuration
        #
        # Only the authentication setting in `…."${hostName}".extraConfig` is
        # changed from the NixOS upstream defaults. There should probably be a
        # separate setting in the Nix configuration for that instead.
        #
        # Source: https://jitsi.github.io/handbook/docs/devops-guide/secure-domain
        services.prosody.virtualHosts."${hostName}".extraConfig = lib.mkForce ''
                authentication = "internal_hashed"
                c2s_require_encryption = false
                admins = { "focus@auth.${hostName}" }
                smacks_max_unacked_stanzas = 5
                smacks_hibernation_time = 60
                smacks_max_hibernated_sessions = 1
                smacks_max_old_sessions = 1
        '';
        services.prosody.virtualHosts."guest.${hostName}" = {
                enabled = true;
                domain = "guest.${hostName}";
                extraConfig = ''
                        authentication = "anonymous"
                        c2s_require_encryption = false
                '';
        };

        # Secure Domain user authentication part 2: Jicofo configuration
        #
        # The `jicofo.xmpp.client.client-proxy` setting is required to not get
        # the `authenticationError: "not-authorized"` error. It is not clear what
        # this parameter exactly does or why it is required and it is not mentioned
        # in the linked documentation anywhere but apparently used in the official
        # Docker container.
        services.jicofo.config = {
                jicofo = {
                        authentication = {
                                enabled = true;
                                type = "XMPP";
                                login-url = "${hostName}";
                        };
                        xmpp = {
                                client = {
                                        client-proxy = "focus.${hostName}";
                                };
                        };
                };              
        };
}
```
Given that this is a pretty popular basic feature, it really feels like there should be a Nix configuration option for the above… I might submit that at some point, but in the mean time you can just use the config above!
