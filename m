From: "nrbray" <nrbray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg: DBG: chan_4 [pinentry to agent_genkey] <- ERR 67108949 No pinentry <GPG Agent>
Date: Fri, 13 Jan 2023 10:05:14 +0000
Message-ID: <210375.c1381590492@nixpkgs.nixlore.dev>
In-Reply-To: <210375@nixpkgs.nixlore.dev>
References: <210375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210375#issuecomment-1381590492
X-GitHub-Login: nrbray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround found.

- tried pinentry-gtk2 # did not work but left in configuration.nix for next step
- tried gpg  --pinentry-mode loopback --debug-level guru  --homedir . --quick-gen-key hovno
```debug
gpg: DBG: chan_4 -> GENKEY --timestamp=20230113T095907
gpg: DBG: chan_4 <- S INQUIRE_MAXLEN 1024
gpg: DBG: chan_4 <- INQUIRE KEYPARAM
gpg: DBG: chan_4 -> D (genkey(ecc(curve 7:Ed25519)(flags eddsa comp)))
gpg: DBG: chan_4 -> END
gpg: DBG: chan_4 <- S INQUIRE_MAXLEN 255
gpg: DBG: chan_4 <- INQUIRE NEW_PASSPHRASE
gpg: DBG: chan_4 -> D *********                                                                                                                                                                                                     
gpg: DBG: chan_4 -> END                                                                                                                                                                                                             
gpg: DBG: chan_4 <- S CACHE_NONCE 953359651C937C2E2031146A                                                                                                                                                                          
gpg: DBG: chan_4 <- [ 44 20 28 31 30 3a 70 75 62 6c 69 63 2d 6b 65 79 ...(85 byte(s) skipped) ]                                                                                                                                     
gpg: DBG: chan_4 <- OK                                                                                                                                                                                                              
gpg: writing self signature                                                                                                                                                                                                         
gpg: DBG: get_keygrip for public key                                                                                                                                                                                                
```
