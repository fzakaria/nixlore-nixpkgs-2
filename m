From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vmware-horizon-client crashes when triggering browser/firefox
Date: Mon, 20 May 2024 16:09:31 +0000
Message-ID: <251148.c2120761201@nixpkgs.nixlore.dev>
In-Reply-To: <251148@nixpkgs.nixlore.dev>
References: <251148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251148#issuecomment-2120761201
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a maybe more precise / more complete description:

### Steps To Reproduce

1. run `LC_ALL=en_US.utf8 /nix/store/xc72w20l5p9fzyli3icq8r0xzfd4h8z3-vmware-horizon-client-2312.1/bin/vmware-view`
   - observe:
     - terminal output
       ```
       Using log file /tmp/vmware-das-g/vmware-horizon-client-58722.log
       ```
     - VMware Horizon Client window for choosing connection appears with warning
       > The display server protocol that you are using is not supported. Recommend to log in with x11 display server protocol configured.

       screenshot
![image](https://github.com/NixOS/nixpkgs/assets/97746/6ccfa13e-d2f1-49b7-98bf-32f3b2797d73)

2. dismiss warning by clicking button «Close»
3. try to connect by double-clicking connection tile
   - observe:
     - VMware Horizon Client window shows "Authenticating…" with a spinner
     - terminal output
       ```
       Signal received.
       XPCOMGlueLoad error for file /nix/store/afawixzycc6rbcdx9fza16az4yinlwdl-firefox-125.0.3/lib/firefox/libxul.so:
       /nix/store/afawixzycc6rbcdx9fza16az4yinlwdl-firefox-125.0.3/lib/firefox/libxul.so: undefined symbol: png_get_next_frame_delay_num, version PNG16_0
       Couldn't load XPCOM
       ```
     - VMware Horizon Client window just disappears
       - screen capture video
[Screen recording 2024-05-20 14-19-38](https://github.com/NixOS/nixpkgs/assets/97746/35bd9e5d-4fe5-45fc-af36-ecd8f6dc538e)

     - exit code `0`
     - content of `/tmp/vmware-das-g/vmware-horizon-client-58722.log````
       2024-05-20 14:18:59.548+02:00: vmware-view 58722| Log for pid=58722 version=8.12.1-23543969
       2024-05-20 14:18:59.596+02:00: vmware-view 58722| CupsLoadLibrary:68: Error opening libcups shared library
       2024-05-20 14:18:59.596+02:00: vmware-view 58722| Initialize:162: Failed to load libcups shared library
       2024-05-20 14:18:59.596+02:00: vmware-view 58722| Attempting to load cryptoki module /usr/lib/vmware/view/pkcs11/libopenscpkcs11.so
       2024-05-20 14:18:59.596+02:00: vmware-view 58722| Init:208: Client is initializing...
       2024-05-20 14:18:59.598+02:00: vmware-view 58722| Loaded 1 modules from /usr/lib/vmware/view/pkcs11
       2024-05-20 14:18:59.622+02:00: vmware-view 58722| Init:208: SSL FIPs is installed successfully.
       2024-05-20 14:18:59.622+02:00: vmware-view 58722| Init:216: gtkmm is already initialized.
       2024-05-20 14:18:59.622+02:00: vmware-view 58722| InitLocalization:173: Skip localization initialization due to no valid localized message domain or path set.
       2024-05-20 14:18:59.622+02:00: vmware-view 58722| Init:233: Disable RDP due to rdp client unavailable.
       2024-05-20 14:18:59.622+02:00: vmware-view 58722| Init:261: View client is running in non-FIPS mode.
       2024-05-20 14:18:59.622+02:00: vmware-view 58722| CdkUtil_SetIpProtocolUsage: setting dual as the addressing mode.
       2024-05-20 14:18:59.622+02:00: vmware-view 58722| Built using OpenSSL 3.0.13 30 Jan 2024
       2024-05-20 14:18:59.622+02:00: vmware-view 58722| Using libcurl/8.6.0 OpenSSL/3.0.13 zlib/1.3
       2024-05-20 14:18:59.622+02:00: vmware-view 58722| SSL settings from Client: TLSv1_1Disabled = true, TLSv1_2Disabled = false, Cipher String = !aNULL:kECDH+AESGCM:ECDH+AESGCM:RSA+AESGCM:kECDH+AES:ECDH+AES:RSA+AES, TLSv1_3Disabled = false, Cipher Suites = TLS_AES_256_GCM_SHA384:TLS_CHACHA20_POLY1305_SHA256:TLS_AES_128_GCM_SHA256, Signature Algorithms = , Support Groups = 
       2024-05-20 14:18:59.622+02:00: vmware-view 58722| CdkKillSwitch_SetBENITServerConnectionMode: BENIT server connection mode setting: 
       2024-05-20 14:18:59.622+02:00: vmware-view 58722| CdkKillSwitch_SetBENITServerConnectionCounts: BENIT server connection mode counts: TCP 1, UDP 0
       2024-05-20 14:18:59.622+02:00: vmware-view 58722| Failed to open file “/etc/vmware/udpProxy/config”: No such file or directory
       2024-05-20 14:18:59.625+02:00: vmware-view 58722| UDPProxy_Initialize: UDP proxy listening on local port 50583...
       2024-05-20 14:18:59.625+02:00: vmware-view 58722| CdkConnection_SetLoopbackPort: loopback port: 50583.
       2024-05-20 14:18:59.631+02:00: vmware-view 58722| Desktop env: 1, idle delay: 0
       2024-05-20 14:18:59.644+02:00: vmware-view 58722| Using glib version 2.80.0
       2024-05-20 14:18:59.644+02:00: vmware-view 58722| Using gtk+ version 3.24.41
       2024-05-20 14:18:59.644+02:00: vmware-view 58722| Using window manager GNOME Shell
       2024-05-20 14:18:59.694+02:00: vmware-view 58722| g_object_get: assertion 'G_IS_OBJECT (object)' failed
       2024-05-20 14:18:59.694+02:00: vmware-view 58722| cdk_broker_view_clear: assertion 'CDK_IS_BROKER_VIEW(view)' failed
       2024-05-20 14:18:59.694+02:00: vmware-view 58722| cdk_broker_view_add_item: assertion 'CDK_IS_BROKER_VIEW(view)' failed
       2024-05-20 14:18:59.695+02:00: vmware-view 58722| g_object_set: assertion 'G_IS_OBJECT (object)' failed
       2024-05-20 14:18:59.695+02:00: vmware-view 58722| g_object_set: assertion 'G_IS_OBJECT (object)' failed
       2024-05-20 14:18:59.716+02:00: vmware-view 58722| display server protocol: wayland
       2024-05-20 14:19:41.717+02:00: vmware-view 58722| cdk_server_is_ws1_access: assertion 'CDK_IS_SERVER(server)' failed
       2024-05-20 14:19:44.136+02:00: vmware-view 58722| Disconnect:1434: Disconnecting server https://vdi.ost.ch:443/
       2024-05-20 14:19:44.136+02:00: vmware-view 58722| HandoffToWorkspaceOne:1230: (55598A6CE5C0) The server is not in Workspace ONE mode.
       2024-05-20 14:19:44.136+02:00: vmware-view 58722| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
       2024-05-20 14:19:44.136+02:00: vmware-view 58722| Icon cache root dir will be: /home/das-g/.vmware/icon/.
       2024-05-20 14:19:44.137+02:00: vmware-view 58722| CdkFs_CopyDirectoryInfo: directory /home/das-g/.vmware/icon/ is empty.
       2024-05-20 14:19:44.137+02:00: vmware-view 58722| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
       2024-05-20 14:19:44.137+02:00: vmware-view 58722| CdkConnection_SetUrlAndQueries: Connection url: https://vdi.ost.ch:443/.
       2024-05-20 14:19:44.137+02:00: vmware-view 58722| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
       2024-05-20 14:19:44.137+02:00: vmware-view 58722| CdkConnection_SetHostnameType: Connection hostname type: Name (1)
       2024-05-20 14:19:44.137+02:00: vmware-view 58722| CdkConnection_SetEffectiveUrl: Connection protocol: https, host: vdi.ost.ch, hostname type: Name, port: 443, path: /, secure: true.
       2024-05-20 14:19:44.137+02:00: vmware-view 58722| CdkConnection_SetEffectiveUrl: Synthetic url: vdi.ost.ch:443, interface: (null), scope: -1.
       2024-05-20 14:19:44.137+02:00: vmware-view 58722| SetVerificationMode:89: SSL security mode: 3.
       2024-05-20 14:19:44.137+02:00: vmware-view 58722| Built using OpenSSL 3.0.13 30 Jan 2024
       2024-05-20 14:19:44.137+02:00: vmware-view 58722| Using libcurl/8.6.0 OpenSSL/3.0.13 zlib/1.3
       2024-05-20 14:19:44.137+02:00: vmware-view 58722| SetTunnelConnectionCertificateMode:756: tunnel connection certificate checking mode : 0.
       2024-05-20 14:19:44.137+02:00: vmware-view 58722| CancelLaunch:436: (55598A58A6F0) Has no pending launching.
       2024-05-20 14:19:44.138+02:00: vmware-view 58722| TaskCombiner: CdkGetConfigurationTask(TODO) added, group task num:1, total task num:1.
       2024-05-20 14:19:44.138+02:00: vmware-view 58722| TaskCombiner: CdkSetLocaleTask(TODO) added, group task num:2, total task num:2.
       2024-05-20 14:19:44.138+02:00: vmware-view 58722| TaskCombiner: Group Tasks(2):CdkGetConfigurationTask(TODO),CdkSetLocaleTask(TODO),
       2024-05-20 14:19:44.159+02:00: vmware-view 58722| CdkConnection_SetProxy: Proxy: (null), type: 0.
       2024-05-20 14:19:44.167+02:00: vmware-view 58722| CdkDnsLookup_ResolveAddress: Unable to resolve server name vdi.ost.ch for IPv6.
       2024-05-20 14:19:44.182+02:00: vmware-view 58722| CdkConnection_CheckPeerReachabilityImpl: peer reachability check returns 1 with error 0.
       2024-05-20 14:19:44.182+02:00: vmware-view 58722| udpProxyLib: socket 101 transition to state SYN_SENT, reason FECSocketDoConnect refCount 4
       
       2024-05-20 14:19:44.193+02:00: vmware-view 58722| udpProxyLib: socket 101 transition to state ESTABLISHED, reason FECSocketSegmentArrives_OPENING refCount 7
       
       2024-05-20 14:19:44.194+02:00: vmware-view 58722| udpProxyLib: socket 101 transition to state FIN_WAIT_1, reason FECSocketDoClose refCount 7
       
       2024-05-20 14:19:44.195+02:00: vmware-view 58722| CdkConnection_SetReachability: reachability: 1.
       2024-05-20 14:19:44.195+02:00: vmware-view 58722| CdkConnection_SetUserMode: Connection user mode: Mixed-mode.
       2024-05-20 14:19:44.195+02:00: vmware-view 58722| CdkConnection_SetPreferredAddress: Preferred server address: 152.96.84.32.
       2024-05-20 14:19:44.195+02:00: vmware-view 58722| CdkConnection_SetAddressType: Connection address type: IPv4 (2)
       2024-05-20 14:19:44.204+02:00: vmware-view 58722| udpProxyLib: socket 101 transition to state TIME_WAIT, reason fw1,ack-fin,fin refCount 7
       
       2024-05-20 14:19:44.943+02:00: vmware-view 58722| TaskCombiner: CreateRequest for CdkSetLocaleTask(REDY).
       2024-05-20 14:19:44.944+02:00: vmware-view 58722| CdkUtil_SetLocalAddress: local ip address 192.168.0.44 is being picked.
       2024-05-20 14:19:44.944+02:00: vmware-view 58722| Send request successful: 0x55598a710db0
       2024-05-20 14:19:45.069+02:00: vmware-view 58722| Verify server's certificate for Request 0x55598a711120
       2024-05-20 14:19:45.069+02:00: vmware-view 58722| Find rpc request 0x55598a711120 from list
       2024-05-20 14:19:45.119+02:00: vmware-view 58722| Read 147 certificates from system store.
       2024-05-20 14:19:45.119+02:00: vmware-view 58722| Alt name 0 sivdics01.ost.ch does not match hostname vdi.ost.ch
       2024-05-20 14:19:45.119+02:00: vmware-view 58722| Alt name 0 sivdics01.ost.ch does not match wildcard *.ost.ch
       2024-05-20 14:19:45.119+02:00: vmware-view 58722| Alt name 1 sivdiuag01.ost.ch does not match hostname vdi.ost.ch
       2024-05-20 14:19:45.119+02:00: vmware-view 58722| Alt name 1 sivdiuag01.ost.ch does not match wildcard *.ost.ch
       2024-05-20 14:19:45.119+02:00: vmware-view 58722| Alt name 2 vdi-client.ost.ch does not match hostname vdi.ost.ch
       2024-05-20 14:19:45.119+02:00: vmware-view 58722| Alt name 2 vdi-client.ost.ch does not match wildcard *.ost.ch
       2024-05-20 14:19:45.119+02:00: vmware-view 58722| Alt name 3 vdi-extern.ost.ch does not match hostname vdi.ost.ch
       2024-05-20 14:19:45.119+02:00: vmware-view 58722| Alt name 3 vdi-extern.ost.ch does not match wildcard *.ost.ch
       2024-05-20 14:19:45.119+02:00: vmware-view 58722| Alt name 4 vdi-intern.ost.ch does not match hostname vdi.ost.ch
       2024-05-20 14:19:45.119+02:00: vmware-view 58722| Alt name 4 vdi-intern.ost.ch does not match wildcard *.ost.ch
       2024-05-20 14:19:45.119+02:00: vmware-view 58722| Alt name 5 matches hostname vdi.ost.ch
       2024-05-20 14:19:45.119+02:00: vmware-view 58722| Found a valid EKU: TLS Web Server Authentication
       2024-05-20 14:19:45.150+02:00: vmware-view 58722| CdkRpc_HandleResponsesAsync: Handle Response with rpc request id: 1.
       2024-05-20 14:19:45.150+02:00: vmware-view 58722| Got a response to request 1.
       2024-05-20 14:19:45.151+02:00: vmware-view 58722| TaskCombiner: ParseResult for CdkSetLocaleTask(PEND).
       2024-05-20 14:19:45.151+02:00: vmware-view 58722| TaskCombiner: CdkSetLocaleTask(DONE) removed, group task num:1, total task num:1.
       2024-05-20 14:19:45.151+02:00: vmware-view 58722| TaskCombiner: SetResult for CdkSetLocaleTask(DONE).
       2024-05-20 14:19:45.151+02:00: vmware-view 58722| ErrorCallback:950: The task 'CdkGetConfigurationTask' failed with error: Your client was not launched with valid SAML2 credentials. Please contact your Administrator. (domain=2194, code=3).
       2024-05-20 14:19:45.151+02:00: vmware-view 58722| OnConnected:2717: Server 'https://vdi.ost.ch:443/' connected.
       2024-05-20 14:19:45.151+02:00: vmware-view 58722| OnConnected:2724: The effective url is https://vdi.ost.ch:443/.
       2024-05-20 14:19:45.151+02:00: vmware-view 58722| HandoffToWorkspaceOne:1234: (55598A6CE5C0) The server is in Workspace ONE mode: vdi.ost.ch/portal/nativeclient
       2024-05-20 14:19:45.151+02:00: vmware-view 58722| CdkWs1Uri_CreateHandoffWs1WebUrl: WS1 handoff web URL: https://vdi.ost.ch/portal/nativeclient
       2024-05-20 14:19:45.151+02:00: vmware-view 58722| CdkWs1Uri_CreateHandoffWs1WebUrl: WS1 handoff web URL: https://vdi.ost.ch/portal/nativeclient
       2024-05-20 14:19:45.161+02:00: vmware-view 58722| Trying to quit client, it will quit after server logged out.
       2024-05-20 14:19:45.161+02:00: vmware-view 58722| Disconnect:1434: Disconnecting server https://vdi.ost.ch:443/
       2024-05-20 14:19:45.161+02:00: vmware-view 58722| CancelLaunch:436: (55598A58A6F0) Has no pending launching.
       2024-05-20 14:19:45.161+02:00: vmware-view 58722| Disconnecting from broker https://vdi.ost.ch:443/
       2024-05-20 14:19:45.161+02:00: vmware-view 58722| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
       2024-05-20 14:19:45.161+02:00: vmware-view 58722| CdkConnection_SetUrlAndQueries: Connection url: .
       2024-05-20 14:19:45.161+02:00: vmware-view 58722| CdkConnection_SetHostnameType: Connection hostname type: Unknown (0)
       2024-05-20 14:19:45.161+02:00: vmware-view 58722| Reseting global state of libcdk.
       2024-05-20 14:19:45.161+02:00: vmware-view 58722| CdkUtil_SetLocalAddress: fd -1 < 0, not retrieving local address.
       2024-05-20 14:19:45.162+02:00: vmware-view 58722| OnLoggedOut:2895: Server (55598A6CE5C0) has logged out.
       2024-05-20 14:19:45.162+02:00: vmware-view 58722| CancelLaunch:436: (55598A58A6F0) Has no pending launching.
       2024-05-20 14:19:45.162+02:00: vmware-view 58722| OnError:70: Handling error 'Your client was not launched with valid SAML2 credentials. Please contact your Administrator.' (domain=2194(CDK_BROKER_ERROR), code=3) from task CdkGetConfigurationTask.
       2024-05-20 14:19:45.162+02:00: vmware-view 58722| cdk_application_on_server_fatal_error: received fatal error 'Your client was not launched with valid SAML2 credentials. Please contact your Administrator.', disconnect server and show error message.
       2024-05-20 14:19:45.162+02:00: vmware-view 58722| Disconnect:1434: Disconnecting server https://vdi.ost.ch:443/
       2024-05-20 14:19:45.162+02:00: vmware-view 58722| TaskCombiner: SetResult for CdkGetConfigurationTask(DEAD).
       2024-05-20 14:19:45.162+02:00: vmware-view 58722| TaskCombiner: CdkGetConfigurationTask(DEAD) removed, group task num:0, total task num:0.
       2024-05-20 14:19:45.162+02:00: vmware-view 58722| Client quits now.
       2024-05-20 14:19:45.162+02:00: vmware-view 58722| Exit:248: Client is finalizing...
       ```
