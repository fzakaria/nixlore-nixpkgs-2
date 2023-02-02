From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-render-docs manual build failure
Date: Thu, 02 Feb 2023 19:55:37 +0000
Message-ID: <214209.c1414286138@nixpkgs.nixlore.dev>
In-Reply-To: <214209@nixpkgs.nixlore.dev>
References: <214209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214209#issuecomment-1414286138
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Um, no idea why it did not show the trace properly, nix has poor tracing generally.
```
    auth_token = mkOpt types.str ''                                                                                                                                                                                                            
      Optional authentication information for token-based authentication:                                                                                                                                                                      
      <link xlink:href="https://docs.mesosphere.com/1.11/security/ent/iam-api/#passing-an-authentication-token" />                                                                                                                             
      It is mutually exclusive with <literal>auth_token_file</literal> and other authentication mechanisms.                                                                                                                                    
    '';
```
I've been lookin around and found similar to the above. Would it be possible for this to fail in case of anchor # in a link? There are others:
```
 url = mkOption {
        type = types.str;
        description = ''                                                                                                                                                                                                                       
          ServerName extension to indicate the name of the server.                                                                                                                                                                             
          http://tools.ietf.org/html/rfc4366#section-3.1                                                                                                                                                                                       
        '';
      };
```
