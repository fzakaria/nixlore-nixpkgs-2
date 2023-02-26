From: "klDen" <klDen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware segmentation fault
Date: Sun, 26 Feb 2023 01:12:32 +0000
Message-ID: <175570.c1445240344@nixpkgs.nixlore.dev>
In-Reply-To: <175570@nixpkgs.nixlore.dev>
References: <175570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175570#issuecomment-1445240344
X-GitHub-Login: klDen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You can try it on unstable branch, workstation was updated to 17.0.0 and kernel modules were update too, so it should work with newer kernels. Sadly it's still not possible to load new kernel modules without rebooting and vmware-workstation won't work without NixOS module due to hardcoded pathes.
> 
> thanks a lot. It's finally started! but can't go through the Welcome window. Nothing happens on pressing 'Finish' button, ![image](https://user-images.githubusercontent.com/118860/206893990-37028ce6-b778-43e4-a3e8-5aa06f64b754.png)
> 
> but console says on this pressing `The value for the SHELL variable was not found in the /etc/shells file`
> 
> Here is full output:
> 
> ```
> ❯❯❯❯ vmware                                                                                                                                                            
> [AppLoader] Cannot get library dependencies. (4a)
> [AppLoader] Fallback to use all shipped libraries.
> I/O warning : failed to load external entity "/etc/vmware/hostd/proxy.xml"
> [AppLoader] Cannot get library dependencies. (4a)
> [AppLoader] Fallback to use all shipped libraries.
> /nix/store/4sygaw7258nm9s8nmxr4cs9kzifm5z9d-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_log_structured_standard
> Failed to load module: /nix/store/4sygaw7258nm9s8nmxr4cs9kzifm5z9d-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
> /nix/store/yxsf59dm5x77v0mg60lxp8adl02bfb1q-vmware-workstation-17.0.0/lib/vmware/lib/libstdc++.so.6/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /nix/store/c5fb723jaqvfx2h0pi7sk3xa7mgb4k82-libproxy-0.4.18/lib/libproxy.so.1)
> Failed to load module: /nix/store/07jsrnqcyw32pzb4wj064jcapaqlvnpn-glib-networking-2.74.0/lib/gio/modules/libgiolibproxy.so
> /nix/store/07jsrnqcyw32pzb4wj064jcapaqlvnpn-glib-networking-2.74.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_byte_array_steal
> Failed to load module: /nix/store/07jsrnqcyw32pzb4wj064jcapaqlvnpn-glib-networking-2.74.0/lib/gio/modules/libgiognutls.so
> /nix/store/07jsrnqcyw32pzb4wj064jcapaqlvnpn-glib-networking-2.74.0/lib/gio/modules/libgioenvironmentproxy.so: undefined symbol: g_uri_is_valid
> Failed to load module: /nix/store/07jsrnqcyw32pzb4wj064jcapaqlvnpn-glib-networking-2.74.0/lib/gio/modules/libgioenvironmentproxy.so
> /nix/store/07jsrnqcyw32pzb4wj064jcapaqlvnpn-glib-networking-2.74.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_set_name
> Failed to load module: /nix/store/07jsrnqcyw32pzb4wj064jcapaqlvnpn-glib-networking-2.74.0/lib/gio/modules/libgiognomeproxy.so
> /nix/store/11zvcj8xwg857yz98n3z582w2lj73rh3-gvfs-1.50.2/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_name
> Failed to load module: /nix/store/11zvcj8xwg857yz98n3z582w2lj73rh3-gvfs-1.50.2/lib/gio/modules/libgioremote-volume-monitor.so
> /nix/store/11zvcj8xwg857yz98n3z582w2lj73rh3-gvfs-1.50.2/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_name
> Failed to load module: /nix/store/11zvcj8xwg857yz98n3z582w2lj73rh3-gvfs-1.50.2/lib/gio/modules/libgvfsdbus.so
> The value for the SHELL variable was not found in the /etc/shells file
> 
> This incident has been reported.
> ```

I'm facing the same issue. I'm using Sway and ZSH.
