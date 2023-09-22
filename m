From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spamassassin: install default rules
Date: Fri, 22 Sep 2023 09:05:06 +0000
Message-ID: <184788.c1731074619@nixpkgs.nixlore.dev>
In-Reply-To: <184788@nixpkgs.nixlore.dev>
References: <184788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184788#issuecomment-1731074619
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great question :-) I hadn't tested that, since I don't use `sa-update` (I prefer to keep the rules deterministic and managed by nix).

I've checked it just now and it seems to behave as expected (matches what I remember from Fedora).

I think `spamassassin -D config --lint` is a good way to check the rule loading behaviour. Here is the output before this PR, without any rules downloaded by `sa-update`, showing it failing because the default ruleset is missing:

output
<pre>
Sep 22 18:48:39.176 [1579521] dbg: config: score set 0 chosen.
Sep 22 18:48:40.568 [1579521] dbg: config: global_state_dir set to /home/dan/.spamassassin
Sep 22 18:48:40.569 [1579521] warn: config: could not find site rules directory
Sep 22 18:48:40.569 [1579521] dbg: config: using "/nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin" for sys rules pre files
Sep 22 18:48:40.570 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/init.pre
Sep 22 18:48:40.570 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v310.pre
Sep 22 18:48:40.570 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v312.pre
Sep 22 18:48:40.571 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v320.pre
Sep 22 18:48:40.571 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v330.pre
Sep 22 18:48:40.571 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v340.pre
Sep 22 18:48:40.571 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v341.pre
Sep 22 18:48:40.571 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v342.pre
Sep 22 18:48:40.572 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v343.pre
Sep 22 18:48:40.572 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v400.pre
Sep 22 18:48:40.572 [1579521] dbg: config: using "/nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin" for default rules dir
Sep 22 18:48:40.573 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_aux_tlds.cf
Sep 22 18:48:40.573 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/72_active.cf
Sep 22 18:48:40.573 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/local.cf
Sep 22 18:48:40.573 [1579521] dbg: config: read file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/regression_tests.cf
Sep 22 18:48:40.574 [1579521] dbg: config: using "/home/dan/.spamassassin/user_prefs" for user prefs file
Sep 22 18:48:40.574 [1579521] dbg: config: read file /home/dan/.spamassassin/user_prefs
Sep 22 18:48:40.575 [1579521] dbg: config: parsing file (pre_config_text)
Sep 22 18:48:40.575 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/init.pre
Sep 22 18:48:40.576 [1579521] dbg: config: enabling compatibility flag welcomelist_blocklist
Sep 22 18:48:40.592 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v310.pre
Sep 22 18:48:40.619 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v312.pre
Sep 22 18:48:40.631 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v320.pre
Sep 22 18:48:40.712 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v330.pre
Sep 22 18:48:40.718 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v340.pre
Sep 22 18:48:40.723 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v341.pre
Sep 22 18:48:40.724 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v342.pre
Sep 22 18:48:40.737 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v343.pre
Sep 22 18:48:40.738 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v400.pre
Sep 22 18:48:40.742 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_aux_tlds.cf
Sep 22 18:48:40.743 [1579521] dbg: config: cleared tld lists
Sep 22 18:48:40.780 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/72_active.cf
Sep 22 18:48:40.781 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/local.cf
Sep 22 18:48:40.782 [1579521] dbg: config: parsing file /nix/store/pg8jmc9dw4y1zw3b1z7lpha58lsrd5jd-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/regression_tests.cf
Sep 22 18:48:40.783 [1579521] dbg: config: parsing file /home/dan/.spamassassin/user_prefs
Sep 22 18:48:40.785 [1579521] dbg: config: parsing file (post_config_text)
Sep 22 18:48:40.786 [1579521] dbg: config: score set for non-existent rule RCVD_IN_DNSWL_HI
Sep 22 18:48:40.786 [1579521] dbg: config: finish parsing
Sep 22 18:48:40.792 [1579521] dbg: config: registryboundaries: 1485 tlds loaded
config: no rules were found!  Do you need to run 'sa-update'?
</pre>

Here is the output after this PR, showing it loading the default ruleset from the nix store:

output
<pre>
Sep 22 18:50:03.776 [1581747] dbg: config: score set 0 chosen.
Sep 22 18:50:05.166 [1581747] dbg: config: global_state_dir set to /home/dan/.spamassassin
Sep 22 18:50:05.166 [1581747] warn: config: could not find site rules directory
Sep 22 18:50:05.167 [1581747] dbg: config: using "/nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin" for sys rules pre files
Sep 22 18:50:05.167 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/init.pre
Sep 22 18:50:05.167 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v310.pre
Sep 22 18:50:05.168 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v312.pre
Sep 22 18:50:05.168 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v320.pre
Sep 22 18:50:05.168 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v330.pre
Sep 22 18:50:05.168 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v340.pre
Sep 22 18:50:05.168 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v341.pre
Sep 22 18:50:05.169 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v342.pre
Sep 22 18:50:05.169 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v343.pre
Sep 22 18:50:05.169 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v400.pre
Sep 22 18:50:05.169 [1581747] dbg: config: using "/nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin" for default rules dir
Sep 22 18:50:05.171 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/10_default_prefs.cf
Sep 22 18:50:05.171 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/10_hasbase.cf
Sep 22 18:50:05.171 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_advance_fee.cf
Sep 22 18:50:05.172 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_aux_tlds.cf
Sep 22 18:50:05.172 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_body_tests.cf
Sep 22 18:50:05.172 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_compensate.cf
Sep 22 18:50:05.172 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_dnsbl_tests.cf
Sep 22 18:50:05.173 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_drugs.cf
Sep 22 18:50:05.173 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_dynrdns.cf
Sep 22 18:50:05.173 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_fake_helo_tests.cf
Sep 22 18:50:05.173 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_freemail.cf
Sep 22 18:50:05.173 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_freemail_domains.cf
Sep 22 18:50:05.174 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_freemail_mailcom_domains.cf
Sep 22 18:50:05.174 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_head_tests.cf
Sep 22 18:50:05.174 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_html_tests.cf
Sep 22 18:50:05.175 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_imageinfo.cf
Sep 22 18:50:05.175 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_mailspike.cf
Sep 22 18:50:05.175 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_meta_tests.cf
Sep 22 18:50:05.175 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_net_tests.cf
Sep 22 18:50:05.175 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_pdfinfo.cf
Sep 22 18:50:05.176 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_phrases.cf
Sep 22 18:50:05.176 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_porn.cf
Sep 22 18:50:05.176 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_ratware.cf
Sep 22 18:50:05.176 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_uri_tests.cf
Sep 22 18:50:05.176 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_vbounce.cf
Sep 22 18:50:05.177 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/23_bayes.cf
Sep 22 18:50:05.177 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_accessdb.cf
Sep 22 18:50:05.177 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_antivirus.cf
Sep 22 18:50:05.178 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_asn.cf
Sep 22 18:50:05.178 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_dcc.cf
Sep 22 18:50:05.178 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_dkim.cf
Sep 22 18:50:05.178 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_dmarc.cf
Sep 22 18:50:05.178 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_dnswl.cf
Sep 22 18:50:05.179 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_pyzor.cf
Sep 22 18:50:05.179 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_razor2.cf
Sep 22 18:50:05.179 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_replace.cf
Sep 22 18:50:05.179 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_spf.cf
Sep 22 18:50:05.179 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_textcat.cf
Sep 22 18:50:05.180 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_uribl.cf
Sep 22 18:50:05.180 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_url_shortener.cf
Sep 22 18:50:05.180 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/30_text_de.cf
Sep 22 18:50:05.180 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/30_text_fr.cf
Sep 22 18:50:05.181 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/30_text_it.cf
Sep 22 18:50:05.181 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/30_text_nl.cf
Sep 22 18:50:05.181 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/30_text_pl.cf
Sep 22 18:50:05.181 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/30_text_pt_br.cf
Sep 22 18:50:05.182 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/50_scores.cf
Sep 22 18:50:05.182 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_adsp_override_dkim.cf
Sep 22 18:50:05.182 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_awl.cf
Sep 22 18:50:05.182 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_bayes_stopwords.cf
Sep 22 18:50:05.183 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_shortcircuit.cf
Sep 22 18:50:05.183 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_txrep.cf
Sep 22 18:50:05.183 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_welcomelist.cf
Sep 22 18:50:05.183 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_welcomelist_auth.cf
Sep 22 18:50:05.184 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_welcomelist_dkim.cf
Sep 22 18:50:05.184 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_welcomelist_spf.cf
Sep 22 18:50:05.184 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_welcomelist_subject.cf
Sep 22 18:50:05.186 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/72_active.cf
Sep 22 18:50:05.187 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/72_scores.cf
Sep 22 18:50:05.188 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/73_sandbox_manual_scores.cf
Sep 22 18:50:05.188 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/local.cf
Sep 22 18:50:05.188 [1581747] dbg: config: read file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/regression_tests.cf
Sep 22 18:50:05.191 [1581747] dbg: config: using "/home/dan/.spamassassin/user_prefs" for user prefs file
Sep 22 18:50:05.191 [1581747] dbg: config: read file /home/dan/.spamassassin/user_prefs
Sep 22 18:50:05.206 [1581747] dbg: config: parsing file (pre_config_text)
Sep 22 18:50:05.206 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/init.pre
Sep 22 18:50:05.206 [1581747] dbg: config: enabling compatibility flag welcomelist_blocklist
Sep 22 18:50:05.223 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v310.pre
Sep 22 18:50:05.250 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v312.pre
Sep 22 18:50:05.261 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v320.pre
Sep 22 18:50:05.343 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v330.pre
Sep 22 18:50:05.349 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v340.pre
Sep 22 18:50:05.354 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v341.pre
Sep 22 18:50:05.355 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v342.pre
Sep 22 18:50:05.368 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v343.pre
Sep 22 18:50:05.369 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/v400.pre
Sep 22 18:50:05.372 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/10_default_prefs.cf
Sep 22 18:50:05.394 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/10_hasbase.cf
Sep 22 18:50:05.396 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_advance_fee.cf
Sep 22 18:50:05.404 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_aux_tlds.cf
Sep 22 18:50:05.404 [1581747] dbg: config: cleared tld lists
Sep 22 18:50:05.442 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_body_tests.cf
Sep 22 18:50:05.448 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_compensate.cf
Sep 22 18:50:05.449 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_dnsbl_tests.cf
Sep 22 18:50:05.454 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_drugs.cf
Sep 22 18:50:05.470 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_dynrdns.cf
Sep 22 18:50:05.478 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_fake_helo_tests.cf
Sep 22 18:50:05.483 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_freemail.cf
Sep 22 18:50:05.486 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_freemail_domains.cf
Sep 22 18:50:05.514 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_freemail_mailcom_domains.cf
Sep 22 18:50:05.517 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_head_tests.cf
Sep 22 18:50:05.542 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_html_tests.cf
Sep 22 18:50:05.550 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_imageinfo.cf
Sep 22 18:50:05.553 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_mailspike.cf
Sep 22 18:50:05.556 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_meta_tests.cf
Sep 22 18:50:05.559 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_net_tests.cf
Sep 22 18:50:05.560 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_pdfinfo.cf
Sep 22 18:50:05.563 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_phrases.cf
Sep 22 18:50:05.571 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_porn.cf
Sep 22 18:50:05.572 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_ratware.cf
Sep 22 18:50:05.589 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_uri_tests.cf
Sep 22 18:50:05.594 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/20_vbounce.cf
Sep 22 18:50:05.619 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/23_bayes.cf
Sep 22 18:50:05.621 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_accessdb.cf
Sep 22 18:50:05.621 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_antivirus.cf
Sep 22 18:50:05.622 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_asn.cf
Sep 22 18:50:05.623 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_dcc.cf
Sep 22 18:50:05.624 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_dkim.cf
Sep 22 18:50:05.628 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_dmarc.cf
Sep 22 18:50:05.630 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_dnswl.cf
Sep 22 18:50:05.631 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_pyzor.cf
Sep 22 18:50:05.632 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_razor2.cf
Sep 22 18:50:05.633 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_replace.cf
Sep 22 18:50:05.641 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_spf.cf
Sep 22 18:50:05.644 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_textcat.cf
Sep 22 18:50:05.644 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_uribl.cf
Sep 22 18:50:05.654 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/25_url_shortener.cf
Sep 22 18:50:05.660 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/30_text_de.cf
Sep 22 18:50:05.665 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/30_text_fr.cf
Sep 22 18:50:05.669 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/30_text_it.cf
Sep 22 18:50:05.670 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/30_text_nl.cf
Sep 22 18:50:05.674 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/30_text_pl.cf
Sep 22 18:50:05.678 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/30_text_pt_br.cf
Sep 22 18:50:05.686 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/50_scores.cf
Sep 22 18:50:05.726 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_adsp_override_dkim.cf
Sep 22 18:50:05.730 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_awl.cf
Sep 22 18:50:05.730 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_bayes_stopwords.cf
Sep 22 18:50:05.740 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_shortcircuit.cf
Sep 22 18:50:05.741 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_txrep.cf
Sep 22 18:50:05.742 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_welcomelist.cf
Sep 22 18:50:05.746 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_welcomelist_auth.cf
Sep 22 18:50:05.840 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_welcomelist_dkim.cf
Sep 22 18:50:05.852 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_welcomelist_spf.cf
Sep 22 18:50:05.856 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/60_welcomelist_subject.cf
Sep 22 18:50:05.858 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/72_active.cf
Sep 22 18:50:05.916 [1581747] dbg: config: found named capture for rule GB_STORAGE_GOOGLE_EMAIL: GB_TO_ADDR
Sep 22 18:50:06.156 [1581747] dbg: config: found named capture for rule __GB_CUSTOM_HTM_URI0: GB_TO_ADDR
Sep 22 18:50:06.156 [1581747] dbg: config: found named capture for rule __GB_CUSTOM_HTM_URI1: GB_TO_ADDR
Sep 22 18:50:06.157 [1581747] dbg: config: found named capture for rule __GB_CUSTOM_HTM_URI2: GB_TO_ADDR
Sep 22 18:50:06.157 [1581747] dbg: config: found named capture for rule __GB_DRUPAL_URI: GB_TO_ADDR
Sep 22 18:50:06.158 [1581747] dbg: config: adjusting regex capture rule __GB_TO_ADDR priority to -10000
Sep 22 18:50:06.308 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/72_scores.cf
Sep 22 18:50:06.332 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/73_sandbox_manual_scores.cf
Sep 22 18:50:06.334 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/local.cf
Sep 22 18:50:06.335 [1581747] dbg: config: parsing file /nix/store/1fx1z60vc4n414alpg0p3ri6mlpbawyr-perl5.38.0-SpamAssassin-4.0.0/share/spamassassin/regression_tests.cf
Sep 22 18:50:06.336 [1581747] dbg: config: parsing file /home/dan/.spamassassin/user_prefs
Sep 22 18:50:06.338 [1581747] dbg: config: parsing file (post_config_text)
Sep 22 18:50:06.340 [1581747] dbg: config: score set for non-existent rule USER_IN_SPF_WHITELIST
Sep 22 18:50:06.340 [1581747] dbg: config: score set for non-existent rule USER_IN_DKIM_WHITELIST
Sep 22 18:50:06.340 [1581747] dbg: config: score set for non-existent rule RP_MATCHES_RCVD
Sep 22 18:50:06.340 [1581747] dbg: config: score set for non-existent rule HELO_LH_HOME
Sep 22 18:50:06.341 [1581747] dbg: config: score set for non-existent rule FILL_THIS_FORM_LOAN
Sep 22 18:50:06.341 [1581747] dbg: config: score set for non-existent rule DRUGS_STOCK_MIMEOLE
Sep 22 18:50:06.341 [1581747] dbg: config: score set for non-existent rule FILL_THIS_FORM_FRAUD_PHISH
Sep 22 18:50:06.341 [1581747] dbg: config: score set for non-existent rule RCVD_NUMERIC_HELO
Sep 22 18:50:06.341 [1581747] dbg: config: score set for non-existent rule DKIMDOMAIN_IN_DWL_UNKNOWN
Sep 22 18:50:06.342 [1581747] dbg: config: score set for non-existent rule DKIMDOMAIN_IN_DWL
Sep 22 18:50:06.342 [1581747] dbg: config: no description set for rule DKIM_POLICY_TESTING
Sep 22 18:50:06.342 [1581747] dbg: config: no description set for rule MSGID_DOLLARS_RANDOM
Sep 22 18:50:06.342 [1581747] dbg: config: no description set for rule HTTPS_HTTP_MISMATCH
Sep 22 18:50:06.343 [1581747] dbg: config: no description set for rule KB_RATWARE_OUTLOOK_08
Sep 22 18:50:06.343 [1581747] dbg: config: no description set for rule NEW_PRODUCTS
Sep 22 18:50:06.344 [1581747] dbg: config: no description set for rule FSL_HELO_BARE_IP_1
Sep 22 18:50:06.344 [1581747] dbg: config: no description set for rule FSL_HELO_SETUP
Sep 22 18:50:06.344 [1581747] dbg: config: no description set for rule JM_RCVD_QMAILV1
Sep 22 18:50:06.344 [1581747] dbg: config: no description set for rule HK_NAME_MR_MRS
Sep 22 18:50:06.344 [1581747] dbg: config: no description set for rule FSL_HELO_DEVICE
Sep 22 18:50:06.345 [1581747] dbg: config: no description set for rule YOUR_DELIVERY_ADDRESS
Sep 22 18:50:06.345 [1581747] dbg: config: no description set for rule RCVD_FORGED_WROTE2
Sep 22 18:50:06.345 [1581747] dbg: config: no description set for rule KB_RATWARE_MSGID
Sep 22 18:50:06.346 [1581747] dbg: config: no description set for rule KB_RATWARE_OUTLOOK_12
Sep 22 18:50:06.346 [1581747] dbg: config: no description set for rule LOTTERY_PH_004470
Sep 22 18:50:06.347 [1581747] dbg: config: no description set for rule JM_I_FEEL_LUCKY
Sep 22 18:50:06.347 [1581747] dbg: config: no description set for rule FROM_MISSP_SPF_FAIL
Sep 22 18:50:06.347 [1581747] dbg: config: no description set for rule DKIM_VERIFIED
Sep 22 18:50:06.348 [1581747] dbg: config: no description set for rule MID_DEGREES
Sep 22 18:50:06.348 [1581747] dbg: config: no description set for rule REPLYTO_WITHOUT_TO_CC
Sep 22 18:50:06.348 [1581747] dbg: config: no description set for rule RCVD_IN_MSPIKE_ZBI
Sep 22 18:50:06.349 [1581747] dbg: config: no description set for rule KB_FAKED_THE_BAT
Sep 22 18:50:06.349 [1581747] dbg: config: no description set for rule TVD_RCVD_SPACE_BRACKET
Sep 22 18:50:06.350 [1581747] dbg: config: no description set for rule URI_ADOBESPARK
Sep 22 18:50:06.350 [1581747] dbg: config: no description set for rule JM_TORA_XM
Sep 22 18:50:06.350 [1581747] dbg: config: no description set for rule LONG_TERM_PRICE
Sep 22 18:50:06.351 [1581747] dbg: config: no description set for rule KB_RATWARE_OUTLOOK_MID
Sep 22 18:50:06.351 [1581747] dbg: config: no description set for rule GEO_QUERY_STRING
Sep 22 18:50:06.351 [1581747] dbg: config: no description set for rule DOS_DEREK_AUG08
Sep 22 18:50:06.352 [1581747] dbg: config: no description set for rule SHORT_TERM_PRICE
Sep 22 18:50:06.352 [1581747] dbg: config: no description set for rule READY_TO_SHIP
Sep 22 18:50:06.352 [1581747] dbg: config: no description set for rule DKIM_POLICY_SIGNALL
Sep 22 18:50:06.352 [1581747] dbg: config: no description set for rule HK_CTE_RAW
Sep 22 18:50:06.353 [1581747] dbg: config: no description set for rule DKIM_POLICY_SIGNSOME
Sep 22 18:50:06.353 [1581747] dbg: config: no description set for rule FSL_HELO_NON_FQDN_1
Sep 22 18:50:06.353 [1581747] dbg: config: no description set for rule STOX_REPLY_TYPE
Sep 22 18:50:06.354 [1581747] dbg: config: no description set for rule BASE64_LENGTH_78_79
Sep 22 18:50:06.354 [1581747] dbg: config: no description set for rule KB_DATE_CONTAINS_TAB
Sep 22 18:50:06.354 [1581747] dbg: config: no description set for rule CTYPE_001C_B
Sep 22 18:50:06.354 [1581747] dbg: config: no description set for rule L_SPAM_TOOL_13
Sep 22 18:50:06.355 [1581747] dbg: config: no description set for rule DOS_STOCK_BAT2
Sep 22 18:50:06.355 [1581747] dbg: config: no description set for rule TVD_PH_BODY_META
Sep 22 18:50:06.355 [1581747] dbg: config: no description set for rule HTML_TITLE_SUBJ_DIFF
Sep 22 18:50:06.355 [1581747] dbg: config: no description set for rule TVD_PP_PHISH
Sep 22 18:50:06.356 [1581747] dbg: config: no description set for rule LIVEFILESTORE
Sep 22 18:50:06.356 [1581747] dbg: config: no description set for rule STOX_REPLY_TYPE_WITHOUT_QUOTES
Sep 22 18:50:06.356 [1581747] dbg: config: no description set for rule MIME_BOUND_EQ_REL
Sep 22 18:50:06.356 [1581747] dbg: config: no description set for rule HK_SCAM
Sep 22 18:50:06.356 [1581747] dbg: config: no description set for rule STOCK_PRICES
Sep 22 18:50:06.356 [1581747] dbg: config: no description set for rule KB_RATWARE_BOUNDARY
Sep 22 18:50:06.357 [1581747] dbg: config: no description set for rule CTYPE_001C_A
Sep 22 18:50:06.358 [1581747] dbg: config: no description set for rule LOTTERY_1
Sep 22 18:50:06.358 [1581747] dbg: config: no description set for rule FAKE_REPLY_C
Sep 22 18:50:06.358 [1581747] dbg: config: no description set for rule THEBAT_UNREG
Sep 22 18:50:06.358 [1581747] dbg: config: no description set for rule HK_RCVD_IP_MULTICAST
Sep 22 18:50:06.359 [1581747] dbg: config: no description set for rule X_MAILER_CME_6543_MSN
Sep 22 18:50:06.359 [1581747] dbg: config: no description set for rule MULTIPART_ALT_NON_TEXT
Sep 22 18:50:06.359 [1581747] dbg: config: no description set for rule HELO_LH_LD
Sep 22 18:50:06.359 [1581747] dbg: config: no description set for rule FSL_INTERIA_ABUSE
Sep 22 18:50:06.359 [1581747] dbg: config: no description set for rule STOX_BOUND_090909_B
Sep 22 18:50:06.360 [1581747] dbg: config: no description set for rule REPTO_INFONUMSCOM
Sep 22 18:50:06.360 [1581747] dbg: config: no description set for rule HELO_OEM
Sep 22 18:50:06.360 [1581747] dbg: config: no description set for rule STOX_AND_PRICE
Sep 22 18:50:06.360 [1581747] dbg: config: no description set for rule KB_RATWARE_OUTLOOK_16
Sep 22 18:50:06.360 [1581747] dbg: config: no description set for rule TVD_FINGER_02
Sep 22 18:50:06.360 [1581747] dbg: config: no description set for rule ADULT_DATING_COMPANY
Sep 22 18:50:06.361 [1581747] dbg: config: no description set for rule HELO_FRIEND
Sep 22 18:50:06.361 [1581747] dbg: config: no description set for rule TVD_EB_PHISH
Sep 22 18:50:06.361 [1581747] dbg: config: no description set for rule CURR_PRICE
Sep 22 18:50:06.362 [1581747] dbg: config: no description set for rule TVD_SPACE_RATIO
Sep 22 18:50:06.363 [1581747] dbg: config: no description set for rule MSOE_MID_WRONG_CASE
Sep 22 18:50:06.363 [1581747] dbg: config: no description set for rule HELO_LOCALHOST
Sep 22 18:50:06.363 [1581747] dbg: config: no description set for rule HIGH_CODEPAGE_URI
Sep 22 18:50:06.363 [1581747] dbg: config: no description set for rule FORGED_SPF_HELO
Sep 22 18:50:06.363 [1581747] dbg: config: no description set for rule SPOOFED_FREEMAIL
Sep 22 18:50:06.364 [1581747] dbg: config: no description set for rule HK_LOTTO
Sep 22 18:50:06.364 [1581747] dbg: config: no description set for rule FSL_FAKE_HOTMAIL_RVCD
Sep 22 18:50:06.364 [1581747] dbg: config: no description set for rule SB_GIF_AND_NO_URIS
Sep 22 18:50:06.525 [1581747] dbg: config: finish parsing
Sep 22 18:50:06.557 [1581747] dbg: config: registryboundaries: 1485 tlds loaded
Sep 22 18:50:07.411 [1581747] dbg: config: score set 2 chosen.
Sep 22 18:50:07.412 [1581747] dbg: config: time limit 300.0 s
Sep 22 18:50:07.420 [1581747] dbg: config: trusted_networks not configured, using internal_networks configuration for trusted_networks
</pre>

Next I ran `sa-update` and let it fetch rules into `/var/lib/spamassassin/4.000000/updates_spamassassin_org`.

This is the output from `result/bin/spamassassin -D config --lint` after this PR, showing it still chooses the downloaded rules from `/var/lib` and ignores the default ruleset in the nix store:

output
<pre>
Sep 22 19:00:51.213 [1586505] dbg: config: score set 0 chosen.
Sep 22 19:00:52.602 [1586505] dbg: config: global_state_dir set to /home/dan/.spamassassin
Sep 22 19:00:52.603 [1586505] dbg: config: using "/etc/mail/spamassassin" for site rules pre files
Sep 22 19:00:52.603 [1586505] dbg: config: read file /etc/mail/spamassassin/init.pre
Sep 22 19:00:52.603 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000" for sys rules pre files
Sep 22 19:00:52.603 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000" for default rules dir
Sep 22 19:00:52.604 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.604 [1586505] dbg: config: using "/etc/mail/spamassassin" for site rules dir
Sep 22 19:00:52.605 [1586505] dbg: config: parsing file (pre_config_text)
Sep 22 19:00:52.605 [1586505] dbg: config: parsing file /etc/mail/spamassassin/init.pre
Sep 22 19:00:52.753 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.753 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/10_default_prefs.cf
Sep 22 19:00:52.753 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/10_default_prefs.cf" for included file
Sep 22 19:00:52.753 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/10_default_prefs.cf
Sep 22 19:00:52.754 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/10_default_prefs.cf
Sep 22 19:00:52.775 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.776 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/10_hasbase.cf
Sep 22 19:00:52.776 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/10_hasbase.cf" for included file
Sep 22 19:00:52.776 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/10_hasbase.cf
Sep 22 19:00:52.776 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/10_hasbase.cf
Sep 22 19:00:52.778 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.779 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_advance_fee.cf
Sep 22 19:00:52.779 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_advance_fee.cf" for included file
Sep 22 19:00:52.779 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_advance_fee.cf
Sep 22 19:00:52.779 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_advance_fee.cf
Sep 22 19:00:52.787 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.787 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_aux_tlds.cf
Sep 22 19:00:52.787 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_aux_tlds.cf" for included file
Sep 22 19:00:52.788 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_aux_tlds.cf
Sep 22 19:00:52.789 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_aux_tlds.cf
Sep 22 19:00:52.789 [1586505] dbg: config: cleared tld lists
Sep 22 19:00:52.827 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.827 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_body_tests.cf
Sep 22 19:00:52.828 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_body_tests.cf" for included file
Sep 22 19:00:52.828 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_body_tests.cf
Sep 22 19:00:52.828 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_body_tests.cf
Sep 22 19:00:52.833 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.834 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_compensate.cf
Sep 22 19:00:52.834 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_compensate.cf" for included file
Sep 22 19:00:52.834 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_compensate.cf
Sep 22 19:00:52.834 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_compensate.cf
Sep 22 19:00:52.835 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.836 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_dnsbl_tests.cf
Sep 22 19:00:52.836 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_dnsbl_tests.cf" for included file
Sep 22 19:00:52.836 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_dnsbl_tests.cf
Sep 22 19:00:52.836 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_dnsbl_tests.cf
Sep 22 19:00:52.842 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.842 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_drugs.cf
Sep 22 19:00:52.842 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_drugs.cf" for included file
Sep 22 19:00:52.842 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_drugs.cf
Sep 22 19:00:52.843 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_drugs.cf
Sep 22 19:00:52.859 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.859 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_dynrdns.cf
Sep 22 19:00:52.859 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_dynrdns.cf" for included file
Sep 22 19:00:52.859 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_dynrdns.cf
Sep 22 19:00:52.860 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_dynrdns.cf
Sep 22 19:00:52.868 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.868 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_fake_helo_tests.cf
Sep 22 19:00:52.868 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_fake_helo_tests.cf" for included file
Sep 22 19:00:52.868 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_fake_helo_tests.cf
Sep 22 19:00:52.869 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_fake_helo_tests.cf
Sep 22 19:00:52.873 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.874 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_freemail.cf
Sep 22 19:00:52.874 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_freemail.cf" for included file
Sep 22 19:00:52.874 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_freemail.cf
Sep 22 19:00:52.874 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_freemail.cf
Sep 22 19:00:52.877 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.877 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_freemail_domains.cf
Sep 22 19:00:52.877 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_freemail_domains.cf" for included file
Sep 22 19:00:52.877 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_freemail_domains.cf
Sep 22 19:00:52.878 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_freemail_domains.cf
Sep 22 19:00:52.907 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.907 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_freemail_mailcom_domains.cf
Sep 22 19:00:52.907 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_freemail_mailcom_domains.cf" for included file
Sep 22 19:00:52.907 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_freemail_mailcom_domains.cf
Sep 22 19:00:52.908 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_freemail_mailcom_domains.cf
Sep 22 19:00:52.910 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.910 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_head_tests.cf
Sep 22 19:00:52.910 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_head_tests.cf" for included file
Sep 22 19:00:52.910 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_head_tests.cf
Sep 22 19:00:52.911 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_head_tests.cf
Sep 22 19:00:52.937 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.937 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_html_tests.cf
Sep 22 19:00:52.937 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_html_tests.cf" for included file
Sep 22 19:00:52.937 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_html_tests.cf
Sep 22 19:00:52.938 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_html_tests.cf
Sep 22 19:00:52.945 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.945 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_imageinfo.cf
Sep 22 19:00:52.946 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_imageinfo.cf" for included file
Sep 22 19:00:52.946 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_imageinfo.cf
Sep 22 19:00:52.946 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_imageinfo.cf
Sep 22 19:00:52.949 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.949 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_mailspike.cf
Sep 22 19:00:52.949 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_mailspike.cf" for included file
Sep 22 19:00:52.949 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_mailspike.cf
Sep 22 19:00:52.950 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_mailspike.cf
Sep 22 19:00:52.952 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.953 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_meta_tests.cf
Sep 22 19:00:52.953 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_meta_tests.cf" for included file
Sep 22 19:00:52.953 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_meta_tests.cf
Sep 22 19:00:52.953 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_meta_tests.cf
Sep 22 19:00:52.957 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.957 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_net_tests.cf
Sep 22 19:00:52.957 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_net_tests.cf" for included file
Sep 22 19:00:52.957 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_net_tests.cf
Sep 22 19:00:52.957 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_net_tests.cf
Sep 22 19:00:52.958 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.959 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_pdfinfo.cf
Sep 22 19:00:52.959 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_pdfinfo.cf" for included file
Sep 22 19:00:52.959 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_pdfinfo.cf
Sep 22 19:00:52.959 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_pdfinfo.cf
Sep 22 19:00:52.963 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.963 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_phrases.cf
Sep 22 19:00:52.963 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_phrases.cf" for included file
Sep 22 19:00:52.963 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_phrases.cf
Sep 22 19:00:52.963 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_phrases.cf
Sep 22 19:00:52.971 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.972 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_porn.cf
Sep 22 19:00:52.972 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_porn.cf" for included file
Sep 22 19:00:52.972 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_porn.cf
Sep 22 19:00:52.972 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_porn.cf
Sep 22 19:00:52.973 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.974 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_ratware.cf
Sep 22 19:00:52.974 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_ratware.cf" for included file
Sep 22 19:00:52.974 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_ratware.cf
Sep 22 19:00:52.975 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_ratware.cf
Sep 22 19:00:52.991 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.991 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_uri_tests.cf
Sep 22 19:00:52.991 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_uri_tests.cf" for included file
Sep 22 19:00:52.992 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_uri_tests.cf
Sep 22 19:00:52.992 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_uri_tests.cf
Sep 22 19:00:52.997 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:52.997 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_vbounce.cf
Sep 22 19:00:52.997 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/20_vbounce.cf" for included file
Sep 22 19:00:52.998 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_vbounce.cf
Sep 22 19:00:52.998 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/20_vbounce.cf
Sep 22 19:00:53.023 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.023 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/23_bayes.cf
Sep 22 19:00:53.024 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/23_bayes.cf" for included file
Sep 22 19:00:53.024 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/23_bayes.cf
Sep 22 19:00:53.024 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/23_bayes.cf
Sep 22 19:00:53.026 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.026 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_accessdb.cf
Sep 22 19:00:53.026 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_accessdb.cf" for included file
Sep 22 19:00:53.027 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_accessdb.cf
Sep 22 19:00:53.027 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_accessdb.cf
Sep 22 19:00:53.027 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.028 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_antivirus.cf
Sep 22 19:00:53.028 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_antivirus.cf" for included file
Sep 22 19:00:53.028 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_antivirus.cf
Sep 22 19:00:53.028 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_antivirus.cf
Sep 22 19:00:53.029 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.029 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_asn.cf
Sep 22 19:00:53.029 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_asn.cf" for included file
Sep 22 19:00:53.029 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_asn.cf
Sep 22 19:00:53.030 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_asn.cf
Sep 22 19:00:53.030 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.031 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dcc.cf
Sep 22 19:00:53.031 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dcc.cf" for included file
Sep 22 19:00:53.031 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dcc.cf
Sep 22 19:00:53.031 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dcc.cf
Sep 22 19:00:53.032 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.033 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dkim.cf
Sep 22 19:00:53.033 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dkim.cf" for included file
Sep 22 19:00:53.033 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dkim.cf
Sep 22 19:00:53.033 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dkim.cf
Sep 22 19:00:53.038 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.038 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dmarc.cf
Sep 22 19:00:53.038 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dmarc.cf" for included file
Sep 22 19:00:53.038 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dmarc.cf
Sep 22 19:00:53.038 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dmarc.cf
Sep 22 19:00:53.040 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.040 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dnswl.cf
Sep 22 19:00:53.040 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dnswl.cf" for included file
Sep 22 19:00:53.040 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dnswl.cf
Sep 22 19:00:53.041 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_dnswl.cf
Sep 22 19:00:53.042 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.042 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_pyzor.cf
Sep 22 19:00:53.042 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_pyzor.cf" for included file
Sep 22 19:00:53.043 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_pyzor.cf
Sep 22 19:00:53.043 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_pyzor.cf
Sep 22 19:00:53.044 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.044 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_razor2.cf
Sep 22 19:00:53.044 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_razor2.cf" for included file
Sep 22 19:00:53.044 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_razor2.cf
Sep 22 19:00:53.044 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_razor2.cf
Sep 22 19:00:53.046 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.046 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_replace.cf
Sep 22 19:00:53.046 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_replace.cf" for included file
Sep 22 19:00:53.046 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_replace.cf
Sep 22 19:00:53.047 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_replace.cf
Sep 22 19:00:53.054 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.054 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_spf.cf
Sep 22 19:00:53.054 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_spf.cf" for included file
Sep 22 19:00:53.055 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_spf.cf
Sep 22 19:00:53.055 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_spf.cf
Sep 22 19:00:53.058 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.058 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_textcat.cf
Sep 22 19:00:53.058 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_textcat.cf" for included file
Sep 22 19:00:53.058 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_textcat.cf
Sep 22 19:00:53.059 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_textcat.cf
Sep 22 19:00:53.059 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.059 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_uribl.cf
Sep 22 19:00:53.060 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_uribl.cf" for included file
Sep 22 19:00:53.060 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_uribl.cf
Sep 22 19:00:53.060 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_uribl.cf
Sep 22 19:00:53.070 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.070 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_url_shortener.cf
Sep 22 19:00:53.070 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/25_url_shortener.cf" for included file
Sep 22 19:00:53.071 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_url_shortener.cf
Sep 22 19:00:53.071 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/25_url_shortener.cf
Sep 22 19:00:53.077 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.077 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_de.cf
Sep 22 19:00:53.077 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_de.cf" for included file
Sep 22 19:00:53.077 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_de.cf
Sep 22 19:00:53.078 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_de.cf
Sep 22 19:00:53.084 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.084 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_fr.cf
Sep 22 19:00:53.084 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_fr.cf" for included file
Sep 22 19:00:53.084 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_fr.cf
Sep 22 19:00:53.085 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_fr.cf
Sep 22 19:00:53.089 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.089 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_it.cf
Sep 22 19:00:53.089 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_it.cf" for included file
Sep 22 19:00:53.089 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_it.cf
Sep 22 19:00:53.090 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_it.cf
Sep 22 19:00:53.090 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.090 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_nl.cf
Sep 22 19:00:53.090 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_nl.cf" for included file
Sep 22 19:00:53.091 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_nl.cf
Sep 22 19:00:53.091 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_nl.cf
Sep 22 19:00:53.095 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.095 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_pl.cf
Sep 22 19:00:53.095 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_pl.cf" for included file
Sep 22 19:00:53.096 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_pl.cf
Sep 22 19:00:53.096 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_pl.cf
Sep 22 19:00:53.100 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.100 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_pt_br.cf
Sep 22 19:00:53.100 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_pt_br.cf" for included file
Sep 22 19:00:53.100 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_pt_br.cf
Sep 22 19:00:53.101 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/30_text_pt_br.cf
Sep 22 19:00:53.110 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.110 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/50_scores.cf
Sep 22 19:00:53.110 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/50_scores.cf" for included file
Sep 22 19:00:53.111 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/50_scores.cf
Sep 22 19:00:53.112 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/50_scores.cf
Sep 22 19:00:53.151 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.151 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_adsp_override_dkim.cf
Sep 22 19:00:53.151 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/60_adsp_override_dkim.cf" for included file
Sep 22 19:00:53.152 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_adsp_override_dkim.cf
Sep 22 19:00:53.152 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_adsp_override_dkim.cf
Sep 22 19:00:53.156 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.156 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_awl.cf
Sep 22 19:00:53.156 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/60_awl.cf" for included file
Sep 22 19:00:53.157 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_awl.cf
Sep 22 19:00:53.157 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_awl.cf
Sep 22 19:00:53.157 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.158 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_bayes_stopwords.cf
Sep 22 19:00:53.158 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/60_bayes_stopwords.cf" for included file
Sep 22 19:00:53.158 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_bayes_stopwords.cf
Sep 22 19:00:53.158 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_bayes_stopwords.cf
Sep 22 19:00:53.168 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.168 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_shortcircuit.cf
Sep 22 19:00:53.168 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/60_shortcircuit.cf" for included file
Sep 22 19:00:53.168 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_shortcircuit.cf
Sep 22 19:00:53.169 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_shortcircuit.cf
Sep 22 19:00:53.170 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.170 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_txrep.cf
Sep 22 19:00:53.170 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/60_txrep.cf" for included file
Sep 22 19:00:53.170 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_txrep.cf
Sep 22 19:00:53.170 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_txrep.cf
Sep 22 19:00:53.171 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.171 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist.cf
Sep 22 19:00:53.171 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist.cf" for included file
Sep 22 19:00:53.171 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist.cf
Sep 22 19:00:53.172 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist.cf
Sep 22 19:00:53.178 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.179 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_auth.cf
Sep 22 19:00:53.179 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_auth.cf" for included file
Sep 22 19:00:53.179 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_auth.cf
Sep 22 19:00:53.182 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_auth.cf
Sep 22 19:00:53.273 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.274 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_dkim.cf
Sep 22 19:00:53.274 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_dkim.cf" for included file
Sep 22 19:00:53.274 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_dkim.cf
Sep 22 19:00:53.275 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_dkim.cf
Sep 22 19:00:53.287 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.287 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_spf.cf
Sep 22 19:00:53.287 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_spf.cf" for included file
Sep 22 19:00:53.287 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_spf.cf
Sep 22 19:00:53.288 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_spf.cf
Sep 22 19:00:53.292 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.292 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_subject.cf
Sep 22 19:00:53.292 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_subject.cf" for included file
Sep 22 19:00:53.292 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_subject.cf
Sep 22 19:00:53.293 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/60_welcomelist_subject.cf
Sep 22 19:00:53.295 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.295 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/72_active.cf
Sep 22 19:00:53.295 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/72_active.cf" for included file
Sep 22 19:00:53.297 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/72_active.cf
Sep 22 19:00:53.310 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/72_active.cf
Sep 22 19:00:53.479 [1586505] dbg: config: found named capture for rule T_GB_STORAGE_GOOGLE_EMAIL: GB_TO_ADDR
Sep 22 19:00:53.480 [1586505] dbg: config: found named capture for rule T_GB_YOUTUBE_EMAIL: GB_TO_ADDR
Sep 22 19:00:53.625 [1586505] dbg: config: found named capture for rule __GB_CUSTOM_HTM_URI0: GB_TO_ADDR
Sep 22 19:00:53.626 [1586505] dbg: config: found named capture for rule __GB_CUSTOM_HTM_URI1: GB_TO_ADDR
Sep 22 19:00:53.626 [1586505] dbg: config: found named capture for rule __GB_CUSTOM_HTM_URI2: GB_TO_ADDR
Sep 22 19:00:53.627 [1586505] dbg: config: found named capture for rule __GB_DRUPAL_URI: GB_TO_ADDR
Sep 22 19:00:53.627 [1586505] dbg: config: adjusting regex capture rule __GB_TO_ADDR priority to -10000
Sep 22 19:00:53.784 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.784 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/72_scores.cf
Sep 22 19:00:53.784 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/72_scores.cf" for included file
Sep 22 19:00:53.785 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/72_scores.cf
Sep 22 19:00:53.785 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/72_scores.cf
Sep 22 19:00:53.811 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.811 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/73_sandbox_manual_scores.cf
Sep 22 19:00:53.811 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/73_sandbox_manual_scores.cf" for included file
Sep 22 19:00:53.811 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/73_sandbox_manual_scores.cf
Sep 22 19:00:53.812 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/73_sandbox_manual_scores.cf
Sep 22 19:00:53.813 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.814 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/local.cf
Sep 22 19:00:53.814 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/local.cf" for included file
Sep 22 19:00:53.814 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/local.cf
Sep 22 19:00:53.814 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/local.cf
Sep 22 19:00:53.815 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.816 [1586505] dbg: config: fixed relative path: /var/lib/spamassassin/4.000000/updates_spamassassin_org/regression_tests.cf
Sep 22 19:00:53.816 [1586505] dbg: config: using "/var/lib/spamassassin/4.000000/updates_spamassassin_org/regression_tests.cf" for included file
Sep 22 19:00:53.816 [1586505] dbg: config: read file /var/lib/spamassassin/4.000000/updates_spamassassin_org/regression_tests.cf
Sep 22 19:00:53.816 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org/regression_tests.cf
Sep 22 19:00:53.817 [1586505] dbg: config: parsing file /var/lib/spamassassin/4.000000/updates_spamassassin_org.cf
Sep 22 19:00:53.817 [1586505] dbg: config: parsing file (post_config_text)
Sep 22 19:00:53.819 [1586505] dbg: config: score set for non-existent rule FILL_THIS_FORM_FRAUD_PHISH
Sep 22 19:00:53.819 [1586505] dbg: config: score set for non-existent rule HELO_LH_HOME
Sep 22 19:00:53.819 [1586505] dbg: config: score set for non-existent rule GB_HASHBL_BTC
Sep 22 19:00:53.819 [1586505] dbg: config: score set for non-existent rule DKIMDOMAIN_IN_DWL
Sep 22 19:00:53.820 [1586505] dbg: config: score set for non-existent rule DKIMDOMAIN_IN_DWL_UNKNOWN
Sep 22 19:00:53.820 [1586505] dbg: config: score set for non-existent rule RP_MATCHES_RCVD
Sep 22 19:00:53.820 [1586505] dbg: config: score set for non-existent rule RCVD_NUMERIC_HELO
Sep 22 19:00:53.820 [1586505] dbg: config: score set for non-existent rule DRUGS_STOCK_MIMEOLE
Sep 22 19:00:53.821 [1586505] dbg: config: score set for non-existent rule FILL_THIS_FORM_LOAN
Sep 22 19:00:53.821 [1586505] dbg: config: no description set for rule SHORTENED_URL_SRC
Sep 22 19:00:53.821 [1586505] dbg: config: no description set for rule HK_CTE_RAW
Sep 22 19:00:53.822 [1586505] dbg: config: no description set for rule FSL_HELO_SETUP
Sep 22 19:00:53.822 [1586505] dbg: config: no description set for rule HIGH_CODEPAGE_URI
Sep 22 19:00:53.822 [1586505] dbg: config: no description set for rule LIVEFILESTORE
Sep 22 19:00:53.822 [1586505] dbg: config: no description set for rule LONG_TERM_PRICE
Sep 22 19:00:53.822 [1586505] dbg: config: no description set for rule KB_DATE_CONTAINS_TAB
Sep 22 19:00:53.823 [1586505] dbg: config: no description set for rule STOX_AND_PRICE
Sep 22 19:00:53.823 [1586505] dbg: config: no description set for rule FSL_INTERIA_ABUSE
Sep 22 19:00:53.823 [1586505] dbg: config: no description set for rule MSOE_MID_WRONG_CASE
Sep 22 19:00:53.823 [1586505] dbg: config: no description set for rule TVD_RCVD_SPACE_BRACKET
Sep 22 19:00:53.823 [1586505] dbg: config: no description set for rule HELO_LOCALHOST
Sep 22 19:00:53.824 [1586505] dbg: config: no description set for rule FSL_HELO_BARE_IP_1
Sep 22 19:00:53.824 [1586505] dbg: config: no description set for rule HK_RCVD_IP_MULTICAST
Sep 22 19:00:53.825 [1586505] dbg: config: no description set for rule BASE64_LENGTH_78_79
Sep 22 19:00:53.825 [1586505] dbg: config: no description set for rule HTTPS_HTTP_MISMATCH
Sep 22 19:00:53.825 [1586505] dbg: config: no description set for rule FSL_HELO_NON_FQDN_1
Sep 22 19:00:53.826 [1586505] dbg: config: no description set for rule SB_GIF_AND_NO_URIS
Sep 22 19:00:53.826 [1586505] dbg: config: no description set for rule DKIM_POLICY_SIGNSOME
Sep 22 19:00:53.826 [1586505] dbg: config: no description set for rule THEBAT_UNREG
Sep 22 19:00:53.826 [1586505] dbg: config: no description set for rule KB_RATWARE_OUTLOOK_16
Sep 22 19:00:53.827 [1586505] dbg: config: no description set for rule FROM_MISSP_SPF_FAIL
Sep 22 19:00:53.827 [1586505] dbg: config: no description set for rule KB_RATWARE_OUTLOOK_08
Sep 22 19:00:53.827 [1586505] dbg: config: no description set for rule HK_SCAM
Sep 22 19:00:53.827 [1586505] dbg: config: no description set for rule JM_RCVD_QMAILV1
Sep 22 19:00:53.828 [1586505] dbg: config: no description set for rule FSL_FAKE_HOTMAIL_RVCD
Sep 22 19:00:53.828 [1586505] dbg: config: no description set for rule TVD_PP_PHISH
Sep 22 19:00:53.828 [1586505] dbg: config: no description set for rule SHORT_TERM_PRICE
Sep 22 19:00:53.828 [1586505] dbg: config: no description set for rule SPOOFED_FREEMAIL
Sep 22 19:00:53.829 [1586505] dbg: config: no description set for rule FSL_HELO_DEVICE
Sep 22 19:00:53.829 [1586505] dbg: config: no description set for rule URI_ADOBESPARK
Sep 22 19:00:53.829 [1586505] dbg: config: no description set for rule TVD_UNDER_VALUED
Sep 22 19:00:53.829 [1586505] dbg: config: no description set for rule DKIM_VERIFIED
Sep 22 19:00:53.829 [1586505] dbg: config: no description set for rule HTML_TITLE_SUBJ_DIFF
Sep 22 19:00:53.829 [1586505] dbg: config: no description set for rule MIME_BOUND_EQ_REL
Sep 22 19:00:53.830 [1586505] dbg: config: no description set for rule CURR_PRICE
Sep 22 19:00:53.830 [1586505] dbg: config: no description set for rule LOTTERY_PH_004470
Sep 22 19:00:53.830 [1586505] dbg: config: no description set for rule L_SPAM_TOOL_13
Sep 22 19:00:53.830 [1586505] dbg: config: no description set for rule KB_FAKED_THE_BAT
Sep 22 19:00:53.831 [1586505] dbg: config: no description set for rule MID_DEGREES
Sep 22 19:00:53.832 [1586505] dbg: config: no description set for rule HK_NAME_MR_MRS
Sep 22 19:00:53.832 [1586505] dbg: config: no description set for rule CTYPE_001C_A
Sep 22 19:00:53.832 [1586505] dbg: config: no description set for rule X_MAILER_CME_6543_MSN
Sep 22 19:00:53.832 [1586505] dbg: config: no description set for rule RCVD_FORGED_WROTE2
Sep 22 19:00:53.833 [1586505] dbg: config: no description set for rule KB_RATWARE_MSGID
Sep 22 19:00:53.833 [1586505] dbg: config: no description set for rule HK_LOTTO
Sep 22 19:00:53.834 [1586505] dbg: config: no description set for rule HELO_FRIEND
Sep 22 19:00:53.834 [1586505] dbg: config: no description set for rule KB_RATWARE_OUTLOOK_MID
Sep 22 19:00:53.834 [1586505] dbg: config: no description set for rule FORGED_SPF_HELO
Sep 22 19:00:53.835 [1586505] dbg: config: no description set for rule FAKE_REPLY_C
Sep 22 19:00:53.835 [1586505] dbg: config: no description set for rule TVD_RATWARE_MSGID_01
Sep 22 19:00:53.836 [1586505] dbg: config: no description set for rule GEO_QUERY_STRING
Sep 22 19:00:53.836 [1586505] dbg: config: no description set for rule MSGID_DOLLARS_RANDOM
Sep 22 19:00:53.836 [1586505] dbg: config: no description set for rule STOCK_PRICES
Sep 22 19:00:53.836 [1586505] dbg: config: no description set for rule TVD_SPACE_RATIO
Sep 22 19:00:53.836 [1586505] dbg: config: no description set for rule TVD_EB_PHISH
Sep 22 19:00:53.837 [1586505] dbg: config: no description set for rule HELO_OEM
Sep 22 19:00:53.837 [1586505] dbg: config: no description set for rule HK_WIN
Sep 22 19:00:53.837 [1586505] dbg: config: no description set for rule RCVD_IN_MSPIKE_ZBI
Sep 22 19:00:53.837 [1586505] dbg: config: no description set for rule HELO_LH_LD
Sep 22 19:00:53.837 [1586505] dbg: config: no description set for rule DOS_DEREK_AUG08
Sep 22 19:00:53.838 [1586505] dbg: config: no description set for rule KB_RATWARE_BOUNDARY
Sep 22 19:00:53.838 [1586505] dbg: config: no description set for rule JM_I_FEEL_LUCKY
Sep 22 19:00:53.838 [1586505] dbg: config: no description set for rule LOTTERY_1
Sep 22 19:00:53.838 [1586505] dbg: config: no description set for rule MULTIPART_ALT_NON_TEXT
Sep 22 19:00:53.838 [1586505] dbg: config: no description set for rule DKIM_POLICY_SIGNALL
Sep 22 19:00:53.839 [1586505] dbg: config: no description set for rule CTYPE_001C_B
Sep 22 19:00:53.839 [1586505] dbg: config: no description set for rule KB_RATWARE_OUTLOOK_12
Sep 22 19:00:53.839 [1586505] dbg: config: no description set for rule DOS_STOCK_BAT2
Sep 22 19:00:53.839 [1586505] dbg: config: no description set for rule TVD_IP_HEX
Sep 22 19:00:53.840 [1586505] dbg: config: no description set for rule STOX_REPLY_TYPE_WITHOUT_QUOTES
Sep 22 19:00:53.840 [1586505] dbg: config: no description set for rule STOX_REPLY_TYPE
Sep 22 19:00:53.841 [1586505] dbg: config: no description set for rule ADULT_DATING_COMPANY
Sep 22 19:00:53.841 [1586505] dbg: config: no description set for rule JM_TORA_XM
Sep 22 19:00:53.841 [1586505] dbg: config: no description set for rule TVD_FINGER_02
Sep 22 19:00:53.841 [1586505] dbg: config: no description set for rule REPLYTO_WITHOUT_TO_CC
Sep 22 19:00:53.842 [1586505] dbg: config: no description set for rule REPTO_INFONUMSCOM
Sep 22 19:00:53.842 [1586505] dbg: config: no description set for rule NEW_PRODUCTS
Sep 22 19:00:53.842 [1586505] dbg: config: no description set for rule DKIM_POLICY_TESTING
Sep 22 19:00:54.010 [1586505] dbg: config: finish parsing
Sep 22 19:00:54.041 [1586505] dbg: config: registryboundaries: 1479 tlds loaded
Sep 22 19:00:54.899 [1586505] dbg: config: score set 0 chosen.
Sep 22 19:00:54.900 [1586505] dbg: config: time limit 300.0 s
Sep 22 19:00:54.909 [1586505] dbg: config: trusted_networks are not configured; it is recommended that you configure trusted_networks manually
</pre>
