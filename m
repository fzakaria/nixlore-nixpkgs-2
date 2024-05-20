From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vmware-horizon-client crashes when triggering browser/firefox
Date: Mon, 20 May 2024 16:15:36 +0000
Message-ID: <251148.c2120771285@nixpkgs.nixlore.dev>
In-Reply-To: <251148@nixpkgs.nixlore.dev>
References: <251148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251148#issuecomment-2120771285
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I set the default browser to GNOME's "Web" (Epiphany), I get a slightly different error message on the terminal output at step 3 of my «steps to reproduce» in https://github.com/NixOS/nixpkgs/issues/251148#issuecomment-2120761201:
```
Signal received.
/run/current-system/sw/bin/epiphany: symbol lookup error: /nix/store/6sdq21n6p8p4r2r7l10gyd1w7132hqlv-gtk4-4.14.3/lib/libgtk-4.so.1: undefined symbol: vkCreateXlibSurfaceKHR
```
`/tmp/vmware-das-g/vmware-horizon-client-114011.log`
```
2024-05-20 18:10:47.568+02:00: vmware-view 114011| Log for pid=114011 version=8.12.1-23543969
2024-05-20 18:10:47.612+02:00: vmware-view 114011| CupsLoadLibrary:68: Error opening libcups shared library
2024-05-20 18:10:47.612+02:00: vmware-view 114011| Initialize:162: Failed to load libcups shared library
2024-05-20 18:10:47.612+02:00: vmware-view 114011| Attempting to load cryptoki module /usr/lib/vmware/view/pkcs11/libopenscpkcs11.so
2024-05-20 18:10:47.612+02:00: vmware-view 114011| Init:208: Client is initializing...
2024-05-20 18:10:47.615+02:00: vmware-view 114011| Loaded 1 modules from /usr/lib/vmware/view/pkcs11
2024-05-20 18:10:47.638+02:00: vmware-view 114011| Init:208: SSL FIPs is installed successfully.
2024-05-20 18:10:47.638+02:00: vmware-view 114011| Init:216: gtkmm is already initialized.
2024-05-20 18:10:47.638+02:00: vmware-view 114011| InitLocalization:173: Skip localization initialization due to no valid localized message domain or path set.
2024-05-20 18:10:47.638+02:00: vmware-view 114011| Init:233: Disable RDP due to rdp client unavailable.
2024-05-20 18:10:47.638+02:00: vmware-view 114011| Init:261: View client is running in non-FIPS mode.
2024-05-20 18:10:47.638+02:00: vmware-view 114011| CdkUtil_SetIpProtocolUsage: setting dual as the addressing mode.
2024-05-20 18:10:47.638+02:00: vmware-view 114011| Built using OpenSSL 3.0.13 30 Jan 2024
2024-05-20 18:10:47.638+02:00: vmware-view 114011| Using libcurl/8.6.0 OpenSSL/3.0.13 zlib/1.3
2024-05-20 18:10:47.638+02:00: vmware-view 114011| SSL settings from Client: TLSv1_1Disabled = true, TLSv1_2Disabled = false, Cipher String = !aNULL:kECDH+AESGCM:ECDH+AESGCM:RSA+AESGCM:kECDH+AES:ECDH+AES:RSA+AES, TLSv1_3Disabled = false, Cipher Suites = TLS_AES_256_GCM_SHA384:TLS_CHACHA20_POLY1305_SHA256:TLS_AES_128_GCM_SHA256, Signature Algorithms = , Support Groups = 
2024-05-20 18:10:47.638+02:00: vmware-view 114011| CdkKillSwitch_SetBENITServerConnectionMode: BENIT server connection mode setting: 
2024-05-20 18:10:47.638+02:00: vmware-view 114011| CdkKillSwitch_SetBENITServerConnectionCounts: BENIT server connection mode counts: TCP 1, UDP 0
2024-05-20 18:10:47.638+02:00: vmware-view 114011| Failed to open file “/etc/vmware/udpProxy/config”: No such file or directory
2024-05-20 18:10:47.641+02:00: vmware-view 114011| UDPProxy_Initialize: UDP proxy listening on local port 56479...
2024-05-20 18:10:47.641+02:00: vmware-view 114011| CdkConnection_SetLoopbackPort: loopback port: 56479.
2024-05-20 18:10:47.648+02:00: vmware-view 114011| Desktop env: 1, idle delay: 0
2024-05-20 18:10:47.661+02:00: vmware-view 114011| Using glib version 2.80.0
2024-05-20 18:10:47.661+02:00: vmware-view 114011| Using gtk+ version 3.24.41
2024-05-20 18:10:47.661+02:00: vmware-view 114011| Using window manager GNOME Shell
2024-05-20 18:10:47.712+02:00: vmware-view 114011| g_object_get: assertion 'G_IS_OBJECT (object)' failed
2024-05-20 18:10:47.712+02:00: vmware-view 114011| cdk_broker_view_clear: assertion 'CDK_IS_BROKER_VIEW(view)' failed
2024-05-20 18:10:47.712+02:00: vmware-view 114011| cdk_broker_view_add_item: assertion 'CDK_IS_BROKER_VIEW(view)' failed
2024-05-20 18:10:47.712+02:00: vmware-view 114011| g_object_set: assertion 'G_IS_OBJECT (object)' failed
2024-05-20 18:10:47.712+02:00: vmware-view 114011| g_object_set: assertion 'G_IS_OBJECT (object)' failed
2024-05-20 18:10:47.733+02:00: vmware-view 114011| display server protocol: wayland
2024-05-20 18:10:50.066+02:00: vmware-view 114011| cdk_server_is_ws1_access: assertion 'CDK_IS_SERVER(server)' failed
2024-05-20 18:10:51.035+02:00: vmware-view 114011| Disconnect:1434: Disconnecting server https://vdi.ost.ch:443/
2024-05-20 18:10:51.036+02:00: vmware-view 114011| HandoffToWorkspaceOne:1230: (557EEB358AA0) The server is not in Workspace ONE mode.
2024-05-20 18:10:51.036+02:00: vmware-view 114011| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2024-05-20 18:10:51.036+02:00: vmware-view 114011| Icon cache root dir will be: /home/das-g/.vmware/icon/.
2024-05-20 18:10:51.038+02:00: vmware-view 114011| CdkFs_CopyDirectoryInfo: directory /home/das-g/.vmware/icon/ is empty.
2024-05-20 18:10:51.038+02:00: vmware-view 114011| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2024-05-20 18:10:51.038+02:00: vmware-view 114011| CdkConnection_SetUrlAndQueries: Connection url: https://vdi.ost.ch:443/.
2024-05-20 18:10:51.038+02:00: vmware-view 114011| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2024-05-20 18:10:51.038+02:00: vmware-view 114011| CdkConnection_SetHostnameType: Connection hostname type: Name (1)
2024-05-20 18:10:51.038+02:00: vmware-view 114011| CdkConnection_SetEffectiveUrl: Connection protocol: https, host: vdi.ost.ch, hostname type: Name, port: 443, path: /, secure: true.
2024-05-20 18:10:51.038+02:00: vmware-view 114011| CdkConnection_SetEffectiveUrl: Synthetic url: vdi.ost.ch:443, interface: (null), scope: -1.
2024-05-20 18:10:51.038+02:00: vmware-view 114011| SetVerificationMode:89: SSL security mode: 3.
2024-05-20 18:10:51.038+02:00: vmware-view 114011| Built using OpenSSL 3.0.13 30 Jan 2024
2024-05-20 18:10:51.038+02:00: vmware-view 114011| Using libcurl/8.6.0 OpenSSL/3.0.13 zlib/1.3
2024-05-20 18:10:51.038+02:00: vmware-view 114011| SetTunnelConnectionCertificateMode:756: tunnel connection certificate checking mode : 0.
2024-05-20 18:10:51.039+02:00: vmware-view 114011| CancelLaunch:436: (557EEB3263B0) Has no pending launching.
2024-05-20 18:10:51.039+02:00: vmware-view 114011| TaskCombiner: CdkGetConfigurationTask(TODO) added, group task num:1, total task num:1.
2024-05-20 18:10:51.040+02:00: vmware-view 114011| TaskCombiner: CdkSetLocaleTask(TODO) added, group task num:2, total task num:2.
2024-05-20 18:10:51.040+02:00: vmware-view 114011| TaskCombiner: Group Tasks(2):CdkGetConfigurationTask(TODO),CdkSetLocaleTask(TODO),
2024-05-20 18:10:51.048+02:00: vmware-view 114011| CdkConnection_SetProxy: Proxy: (null), type: 0.
2024-05-20 18:10:51.073+02:00: vmware-view 114011| CdkDnsLookup_ResolveAddress: Unable to resolve server name vdi.ost.ch for IPv6.
2024-05-20 18:10:51.074+02:00: vmware-view 114011| CdkConnection_CheckPeerReachabilityImpl: peer reachability check returns 1 with error 0.
2024-05-20 18:10:51.074+02:00: vmware-view 114011| udpProxyLib: socket 101 transition to state SYN_SENT, reason FECSocketDoConnect refCount 4

2024-05-20 18:10:51.083+02:00: vmware-view 114011| udpProxyLib: socket 101 transition to state ESTABLISHED, reason FECSocketSegmentArrives_OPENING refCount 7

2024-05-20 18:10:51.084+02:00: vmware-view 114011| CdkConnection_SetReachability: reachability: 1.
2024-05-20 18:10:51.084+02:00: vmware-view 114011| CdkConnection_SetUserMode: Connection user mode: Mixed-mode.
2024-05-20 18:10:51.084+02:00: vmware-view 114011| CdkConnection_SetPreferredAddress: Preferred server address: 152.96.84.32.
2024-05-20 18:10:51.084+02:00: vmware-view 114011| CdkConnection_SetAddressType: Connection address type: IPv4 (2)
2024-05-20 18:10:51.088+02:00: vmware-view 114011| udpProxyLib: socket 101 transition to state FIN_WAIT_1, reason FECSocketDoClose refCount 7

2024-05-20 18:10:51.181+02:00: vmware-view 114011| udpProxyLib: socket 101 transition to state CLOSED, reason es,val-seq,rst refCount 7

2024-05-20 18:10:51.181+02:00: vmware-view 114011| udpProxyLib: FECSocketDestroy: Destroying listen socket 101

2024-05-20 18:10:51.781+02:00: vmware-view 114011| TaskCombiner: CreateRequest for CdkSetLocaleTask(REDY).
2024-05-20 18:10:51.781+02:00: vmware-view 114011| CdkUtil_SetLocalAddress: local ip address 192.168.0.44 is being picked.
2024-05-20 18:10:51.781+02:00: vmware-view 114011| Send request successful: 0x557eeb3a5ce0
2024-05-20 18:10:51.907+02:00: vmware-view 114011| Verify server's certificate for Request 0x557eeb39d380
2024-05-20 18:10:51.907+02:00: vmware-view 114011| Find rpc request 0x557eeb39d380 from list
2024-05-20 18:10:51.956+02:00: vmware-view 114011| Read 147 certificates from system store.
2024-05-20 18:10:51.956+02:00: vmware-view 114011| Alt name 0 sivdics01.ost.ch does not match hostname vdi.ost.ch
2024-05-20 18:10:51.956+02:00: vmware-view 114011| Alt name 0 sivdics01.ost.ch does not match wildcard *.ost.ch
2024-05-20 18:10:51.956+02:00: vmware-view 114011| Alt name 1 sivdiuag01.ost.ch does not match hostname vdi.ost.ch
2024-05-20 18:10:51.956+02:00: vmware-view 114011| Alt name 1 sivdiuag01.ost.ch does not match wildcard *.ost.ch
2024-05-20 18:10:51.956+02:00: vmware-view 114011| Alt name 2 vdi-client.ost.ch does not match hostname vdi.ost.ch
2024-05-20 18:10:51.956+02:00: vmware-view 114011| Alt name 2 vdi-client.ost.ch does not match wildcard *.ost.ch
2024-05-20 18:10:51.956+02:00: vmware-view 114011| Alt name 3 vdi-extern.ost.ch does not match hostname vdi.ost.ch
2024-05-20 18:10:51.956+02:00: vmware-view 114011| Alt name 3 vdi-extern.ost.ch does not match wildcard *.ost.ch
2024-05-20 18:10:51.956+02:00: vmware-view 114011| Alt name 4 vdi-intern.ost.ch does not match hostname vdi.ost.ch
2024-05-20 18:10:51.956+02:00: vmware-view 114011| Alt name 4 vdi-intern.ost.ch does not match wildcard *.ost.ch
2024-05-20 18:10:51.956+02:00: vmware-view 114011| Alt name 5 matches hostname vdi.ost.ch
2024-05-20 18:10:51.956+02:00: vmware-view 114011| Found a valid EKU: TLS Web Server Authentication
2024-05-20 18:10:51.989+02:00: vmware-view 114011| CdkRpc_HandleResponsesAsync: Handle Response with rpc request id: 1.
2024-05-20 18:10:51.989+02:00: vmware-view 114011| Got a response to request 1.
2024-05-20 18:10:51.989+02:00: vmware-view 114011| TaskCombiner: ParseResult for CdkSetLocaleTask(PEND).
2024-05-20 18:10:51.990+02:00: vmware-view 114011| TaskCombiner: CdkSetLocaleTask(DONE) removed, group task num:1, total task num:1.
2024-05-20 18:10:51.990+02:00: vmware-view 114011| TaskCombiner: SetResult for CdkSetLocaleTask(DONE).
2024-05-20 18:10:51.990+02:00: vmware-view 114011| ErrorCallback:950: The task 'CdkGetConfigurationTask' failed with error: Your client was not launched with valid SAML2 credentials. Please contact your Administrator. (domain=2193, code=3).
2024-05-20 18:10:51.990+02:00: vmware-view 114011| OnConnected:2717: Server 'https://vdi.ost.ch:443/' connected.
2024-05-20 18:10:51.990+02:00: vmware-view 114011| OnConnected:2724: The effective url is https://vdi.ost.ch:443/.
2024-05-20 18:10:51.990+02:00: vmware-view 114011| HandoffToWorkspaceOne:1234: (557EEB358AA0) The server is in Workspace ONE mode: vdi.ost.ch/portal/nativeclient
2024-05-20 18:10:51.990+02:00: vmware-view 114011| CdkWs1Uri_CreateHandoffWs1WebUrl: WS1 handoff web URL: https://vdi.ost.ch/portal/nativeclient
2024-05-20 18:10:51.990+02:00: vmware-view 114011| CdkWs1Uri_CreateHandoffWs1WebUrl: WS1 handoff web URL: https://vdi.ost.ch/portal/nativeclient
2024-05-20 18:10:52.002+02:00: vmware-view 114011| Trying to quit client, it will quit after server logged out.
2024-05-20 18:10:52.002+02:00: vmware-view 114011| Disconnect:1434: Disconnecting server https://vdi.ost.ch:443/
2024-05-20 18:10:52.002+02:00: vmware-view 114011| CancelLaunch:436: (557EEB3263B0) Has no pending launching.
2024-05-20 18:10:52.002+02:00: vmware-view 114011| Disconnecting from broker https://vdi.ost.ch:443/
2024-05-20 18:10:52.002+02:00: vmware-view 114011| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2024-05-20 18:10:52.002+02:00: vmware-view 114011| CdkConnection_SetUrlAndQueries: Connection url: .
2024-05-20 18:10:52.002+02:00: vmware-view 114011| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
2024-05-20 18:10:52.002+02:00: vmware-view 114011| Reseting global state of libcdk.
2024-05-20 18:10:52.002+02:00: vmware-view 114011| CdkUtil_SetLocalAddress: fd -1 < 0, not retrieving local address.
2024-05-20 18:10:52.003+02:00: vmware-view 114011| OnLoggedOut:2895: Server (557EEB358AA0) has logged out.
2024-05-20 18:10:52.003+02:00: vmware-view 114011| CancelLaunch:436: (557EEB3263B0) Has no pending launching.
2024-05-20 18:10:52.003+02:00: vmware-view 114011| OnError:70: Handling error 'Your client was not launched with valid SAML2 credentials. Please contact your Administrator.' (domain=2193(CDK_BROKER_ERROR), code=3) from task CdkGetConfigurationTask.
2024-05-20 18:10:52.003+02:00: vmware-view 114011| cdk_application_on_server_fatal_error: received fatal error 'Your client was not launched with valid SAML2 credentials. Please contact your Administrator.', disconnect server and show error message.
2024-05-20 18:10:52.003+02:00: vmware-view 114011| Disconnect:1434: Disconnecting server https://vdi.ost.ch:443/
2024-05-20 18:10:52.003+02:00: vmware-view 114011| TaskCombiner: SetResult for CdkGetConfigurationTask(DEAD).
2024-05-20 18:10:52.003+02:00: vmware-view 114011| TaskCombiner: CdkGetConfigurationTask(DEAD) removed, group task num:0, total task num:0.
2024-05-20 18:10:52.003+02:00: vmware-view 114011| Client quits now.
2024-05-20 18:10:52.003+02:00: vmware-view 114011| Exit:248: Client is finalizing...
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240519.6c0b7a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/r8nhgnkxacbnf4kv8kdi8b6ks3k9b16i-source`
