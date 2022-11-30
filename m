From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: remmina: closes connection after RDP login
Date: Wed, 30 Nov 2022 21:48:27 +0000
Message-ID: <203807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203807
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I try to setup a RDP connection to a Windows (10) machine, I see an error and the connection is closed after that (I never get any image).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup an RDP session in remmina
2. Connect, filling in credentials and in my case accept a 2FA prompt
3. See the following error: `[ERROR][com.freerdp.codec] - Failed to transfer video frame (status=-22) (Invalid argument)`

Remmina error log
```
[19:29:53:293] [2031054:2031640] [DEBUG][com.freerdp.core] - freerdp_connect:freerdp_set_last_error_ex resetting error state
[19:29:53:293] [2031054:2031640] [DEBUG][com.freerdp.client.common.cmdline] - loading channelEx rdpdr
[19:29:53:293] [2031054:2031640] [DEBUG][com.freerdp.client.common.cmdline] - loading channelEx rdpsnd
[19:29:53:293] [2031054:2031640] [DEBUG][com.freerdp.channels.cliprdr.client] - VirtualChannelEntryEx
[19:29:53:293] [2031054:2031640] [DEBUG][com.freerdp.client.common.cmdline] - loading channelEx cliprdr
[19:29:53:293] [2031054:2031640] [DEBUG][com.freerdp.channels.drdynvc.client] - VirtualChannelEntryEx
[19:29:53:293] [2031054:2031640] [DEBUG][com.freerdp.client.common.cmdline] - loading channelEx drdynvc
[19:29:53:299] [2031054:2031640] [DEBUG][com.freerdp.primitives] - primitives benchmark result:
[19:29:53:471] [2031054:2031640] [DEBUG][com.freerdp.primitives] -  * generic= 14
[19:29:53:627] [2031054:2031640] [DEBUG][com.freerdp.primitives] -  * optimized= 42
[19:29:53:627] [2031054:2031640] [DEBUG][com.freerdp.primitives] - primitives autodetect, using optimized
[19:29:54:892] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - Enabling security layer negotiation: TRUE
[19:29:54:892] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - Enabling restricted admin mode: FALSE
[19:29:54:892] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - Enabling RDP security: TRUE
[19:29:54:892] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - Enabling TLS security: TRUE
[19:29:54:892] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - Enabling NLA security: TRUE
[19:29:54:892] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - Enabling NLA extended security: FALSE
[19:29:54:892] [2031054:2031640] [DEBUG][com.freerdp.core.connection] - rdp_client_transition_to_state CONNECTION_STATE_INITIAL --> CONNECTION_STATE_NEGO
[19:29:54:892] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - state: NEGO_STATE_NLA
[19:29:54:892] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - Attempting NLA security
[19:29:54:901] [2031054:2031640] [DEBUG][com.freerdp.core] - transport_connect:freerdp_set_last_error_ex resetting error state
[19:29:54:901] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - VIRTUAL_CONNECTION_STATE_INITIAL
[19:29:54:901] [2031054:2031640] [DEBUG][com.freerdp.core] - freerdp_tcp_connect:freerdp_set_last_error_ex resetting error state
[19:29:54:901] [2031054:2031640] [DEBUG][com.freerdp.core] - connecting to peer <ip address>
[19:29:54:975] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - CLIENT_IN_CHANNEL_STATE_CONNECTED
[19:30:01:903] [2031054:2031640] [DEBUG][com.winpr.sspi] - InitSecurityInterfaceExA
[19:30:01:903] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_INITIAL to NTLM_STATE_INITIAL
[19:30:01:903] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_INITIAL to NTLM_STATE_NEGOTIATE
[19:30:01:903] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - Write flags [0xe20882b7] NTLMSSP_NEGOTIATE_UNICODE|NTLMSSP_NEGOTIATE_OEM|NTLMSSP_REQUEST_TARGET|NTLMSSP_NEGOTIATE_SIGN|NTLMSSP_NEGOTIATE_SEAL|NTLMSSP_NEGOTIATE_LM_KEY|NTLMSSP_NEGOTIATE_NTLM|NTLMSSP_NEGOTIATE_ALWAYS_SIGN|NTLMSSP_NEGOTIATE_EXTENDED_SESSION_SECURITY|NTLMSSP_NEGOTIATE_VERSION|NTLMSSP_NEGOTIATE_128|NTLMSSP_NEGOTIATE_KEY_EXCH
[19:30:01:903] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_NEGOTIATE to NTLM_STATE_CHALLENGE
[19:30:01:904] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - CLIENT_IN_CHANNEL_STATE_SECURITY
[19:30:01:904] [2031054:2031640] [DEBUG][com.freerdp.core] - freerdp_tcp_connect:freerdp_set_last_error_ex resetting error state
[19:30:01:904] [2031054:2031640] [DEBUG][com.freerdp.core] - connecting to peer <ip address>
[19:30:01:961] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - CLIENT_OUT_CHANNEL_STATE_CONNECTED
[19:30:01:962] [2031054:2031640] [DEBUG][com.winpr.sspi] - InitSecurityInterfaceExA
[19:30:01:962] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_INITIAL to NTLM_STATE_INITIAL
[19:30:01:962] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_INITIAL to NTLM_STATE_NEGOTIATE
[19:30:01:962] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - Write flags [0xe20882b7] NTLMSSP_NEGOTIATE_UNICODE|NTLMSSP_NEGOTIATE_OEM|NTLMSSP_REQUEST_TARGET|NTLMSSP_NEGOTIATE_SIGN|NTLMSSP_NEGOTIATE_SEAL|NTLMSSP_NEGOTIATE_LM_KEY|NTLMSSP_NEGOTIATE_NTLM|NTLMSSP_NEGOTIATE_ALWAYS_SIGN|NTLMSSP_NEGOTIATE_EXTENDED_SESSION_SECURITY|NTLMSSP_NEGOTIATE_VERSION|NTLMSSP_NEGOTIATE_128|NTLMSSP_NEGOTIATE_KEY_EXCH
[19:30:01:962] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_NEGOTIATE to NTLM_STATE_CHALLENGE
[19:30:01:962] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - CLIENT_OUT_CHANNEL_STATE_SECURITY
[19:30:02:834] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - Read flags [0xe2898235] NTLMSSP_NEGOTIATE_UNICODE|NTLMSSP_REQUEST_TARGET|NTLMSSP_NEGOTIATE_SIGN|NTLMSSP_NEGOTIATE_SEAL|NTLMSSP_NEGOTIATE_NTLM|NTLMSSP_NEGOTIATE_ALWAYS_SIGN|NTLMSSP_TARGET_TYPE_DOMAIN|NTLMSSP_NEGOTIATE_EXTENDED_SESSION_SECURITY|NTLMSSP_NEGOTIATE_TARGET_INFO|NTLMSSP_NEGOTIATE_VERSION|NTLMSSP_NEGOTIATE_128|NTLMSSP_NEGOTIATE_KEY_EXCH
[19:30:02:834] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_CHALLENGE to NTLM_STATE_AUTHENTICATE
[19:30:02:834] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - Write flags [0xe288b235] NTLMSSP_NEGOTIATE_UNICODE|NTLMSSP_REQUEST_TARGET|NTLMSSP_NEGOTIATE_SIGN|NTLMSSP_NEGOTIATE_SEAL|NTLMSSP_NEGOTIATE_NTLM|NTLMSSP_NEGOTIATE_DOMAIN_SUPPLIED|NTLMSSP_NEGOTIATE_WORKSTATION_SUPPLIED|NTLMSSP_NEGOTIATE_ALWAYS_SIGN|NTLMSSP_NEGOTIATE_EXTENDED_SESSION_SECURITY|NTLMSSP_NEGOTIATE_TARGET_INFO|NTLMSSP_NEGOTIATE_VERSION|NTLMSSP_NEGOTIATE_128|NTLMSSP_NEGOTIATE_KEY_EXCH
[19:30:02:834] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_AUTHENTICATE to NTLM_STATE_FINAL
[19:30:02:834] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - CLIENT_IN_CHANNEL_STATE_NEGOTIATED
[19:30:02:834] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Sending CONN/B1 RTS PDU
[19:30:02:834] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - CLIENT_IN_CHANNEL_STATE_OPENED
[19:30:04:392] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - Read flags [0xe2898235] NTLMSSP_NEGOTIATE_UNICODE|NTLMSSP_REQUEST_TARGET|NTLMSSP_NEGOTIATE_SIGN|NTLMSSP_NEGOTIATE_SEAL|NTLMSSP_NEGOTIATE_NTLM|NTLMSSP_NEGOTIATE_ALWAYS_SIGN|NTLMSSP_TARGET_TYPE_DOMAIN|NTLMSSP_NEGOTIATE_EXTENDED_SESSION_SECURITY|NTLMSSP_NEGOTIATE_TARGET_INFO|NTLMSSP_NEGOTIATE_VERSION|NTLMSSP_NEGOTIATE_128|NTLMSSP_NEGOTIATE_KEY_EXCH
[19:30:04:392] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_CHALLENGE to NTLM_STATE_AUTHENTICATE
[19:30:04:392] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - Write flags [0xe288b235] NTLMSSP_NEGOTIATE_UNICODE|NTLMSSP_REQUEST_TARGET|NTLMSSP_NEGOTIATE_SIGN|NTLMSSP_NEGOTIATE_SEAL|NTLMSSP_NEGOTIATE_NTLM|NTLMSSP_NEGOTIATE_DOMAIN_SUPPLIED|NTLMSSP_NEGOTIATE_WORKSTATION_SUPPLIED|NTLMSSP_NEGOTIATE_ALWAYS_SIGN|NTLMSSP_NEGOTIATE_EXTENDED_SESSION_SECURITY|NTLMSSP_NEGOTIATE_TARGET_INFO|NTLMSSP_NEGOTIATE_VERSION|NTLMSSP_NEGOTIATE_128|NTLMSSP_NEGOTIATE_KEY_EXCH
[19:30:04:392] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_AUTHENTICATE to NTLM_STATE_FINAL
[19:30:04:392] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - CLIENT_OUT_CHANNEL_STATE_NEGOTIATED
[19:30:04:392] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Sending CONN/A1 RTS PDU
[19:30:04:392] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - CLIENT_OUT_CHANNEL_STATE_OPENED
[19:30:04:392] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - VIRTUAL_CONNECTION_STATE_OUT_CHANNEL_WAIT
[19:30:04:596] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - VIRTUAL_CONNECTION_STATE_WAIT_A3W
[19:30:05:847] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RTS
[19:30:05:847] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RTS
[19:30:05:847] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Receiving CONN/A3 RTS PDU: ConnectionTimeout: 120000
[19:30:05:847] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - VIRTUAL_CONNECTION_STATE_WAIT_C2
[19:30:05:847] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RTS
[19:30:05:847] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RTS
[19:30:05:847] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Receiving CONN/C2 RTS PDU: ConnectionTimeout: 65536 ReceiveWindowSize: 0
[19:30:05:847] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - VIRTUAL_CONNECTION_STATE_OPENED
[19:30:05:847] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - RPC_CLIENT_STATE_ESTABLISHED
[19:30:05:847] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - Sending Bind PDU
[19:30:05:847] [2031054:2031640] [DEBUG][com.winpr.sspi] - InitSecurityInterfaceExA
[19:30:05:847] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_INITIAL to NTLM_STATE_INITIAL
[19:30:05:847] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_INITIAL to NTLM_STATE_NEGOTIATE
[19:30:05:847] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - Write flags [0xe2088297] NTLMSSP_NEGOTIATE_UNICODE|NTLMSSP_NEGOTIATE_OEM|NTLMSSP_REQUEST_TARGET|NTLMSSP_NEGOTIATE_SIGN|NTLMSSP_NEGOTIATE_LM_KEY|NTLMSSP_NEGOTIATE_NTLM|NTLMSSP_NEGOTIATE_ALWAYS_SIGN|NTLMSSP_NEGOTIATE_EXTENDED_SESSION_SECURITY|NTLMSSP_NEGOTIATE_VERSION|NTLMSSP_NEGOTIATE_128|NTLMSSP_NEGOTIATE_KEY_EXCH
[19:30:05:847] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_NEGOTIATE to NTLM_STATE_CHALLENGE
[19:30:05:847] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - RPC_CLIENT_STATE_WAIT_SECURE_BIND_ACK
[19:30:05:883] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_BIND_ACK
[19:30:05:883] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_BIND_ACK
[19:30:05:883] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - Receiving BindAck PDU
[19:30:05:883] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - Read flags [0xe2898215] NTLMSSP_NEGOTIATE_UNICODE|NTLMSSP_REQUEST_TARGET|NTLMSSP_NEGOTIATE_SIGN|NTLMSSP_NEGOTIATE_NTLM|NTLMSSP_NEGOTIATE_ALWAYS_SIGN|NTLMSSP_TARGET_TYPE_DOMAIN|NTLMSSP_NEGOTIATE_EXTENDED_SESSION_SECURITY|NTLMSSP_NEGOTIATE_TARGET_INFO|NTLMSSP_NEGOTIATE_VERSION|NTLMSSP_NEGOTIATE_128|NTLMSSP_NEGOTIATE_KEY_EXCH
[19:30:05:883] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_CHALLENGE to NTLM_STATE_AUTHENTICATE
[19:30:05:884] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - Write flags [0xe288b215] NTLMSSP_NEGOTIATE_UNICODE|NTLMSSP_REQUEST_TARGET|NTLMSSP_NEGOTIATE_SIGN|NTLMSSP_NEGOTIATE_NTLM|NTLMSSP_NEGOTIATE_DOMAIN_SUPPLIED|NTLMSSP_NEGOTIATE_WORKSTATION_SUPPLIED|NTLMSSP_NEGOTIATE_ALWAYS_SIGN|NTLMSSP_NEGOTIATE_EXTENDED_SESSION_SECURITY|NTLMSSP_NEGOTIATE_TARGET_INFO|NTLMSSP_NEGOTIATE_VERSION|NTLMSSP_NEGOTIATE_128|NTLMSSP_NEGOTIATE_KEY_EXCH
[19:30:05:884] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_AUTHENTICATE to NTLM_STATE_FINAL
[19:30:05:884] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - Sending RpcAuth3 PDU
[19:30:05:884] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rpc] - RPC_CLIENT_STATE_CONTEXT_NEGOTIATED
[19:30:05:884] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.tsg] - TsProxyCreateTunnelWriteRequest: TSG_PACKET { packetId=TSG_PACKET_TYPE_VERSIONCAPS [0x00005643], versioncaps { header { ComponentId=0x5452, PacketId=0x5643 } capabilities { TSG_CAPABILITY_TYPE_NAP { capabilities=0x0000001f } } numCapabilities=0x00000001, majorVersion=0x0001, minorVersion=0x0001, quarantineCapabilities=0x0000 } }
[19:30:05:884] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.tsg] - TSG_STATE_INITIAL -> TSG_STATE_INITIAL
[19:30:05:989] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:05:989] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.tsg] - TsProxyCreateTunnelReadResponse: TSG_PACKET_TYPE_CAPS_RESPONSE
[19:30:05:989] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.tsg] - TSG_STATE_INITIAL -> TSG_STATE_CONNECTED
[19:30:05:989] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.tsg] - TsProxyAuthorizeTunnelWriteRequest
[19:30:12:277] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:12:277] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.tsg] - TsProxyAuthorizeTunnelReadResponse: TSG_PACKET_TYPE_RESPONSE
[19:30:12:277] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.tsg] - TSG_STATE_CONNECTED -> TSG_STATE_AUTHORIZED
[19:30:12:277] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.tsg] - TsProxyMakeTunnelCallWriteRequest
[19:30:12:277] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.tsg] - TsProxyCreateChannelWriteRequest
[19:30:12:481] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:12:481] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.tsg] - TsProxyCreateChannelReadResponse
[19:30:12:481] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.tsg] - TSG_STATE_AUTHORIZED -> TSG_STATE_CHANNEL_CREATED
[19:30:12:481] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.tsg] - TsProxySetupReceivePipeWriteRequest
[19:30:12:481] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.tsg] - TSG_STATE_CHANNEL_CREATED -> TSG_STATE_PIPE_CREATED
[19:30:12:481] [2031054:2031640] [INFO][com.freerdp.core.gateway.tsg] - TS Gateway Connection Success
[19:30:12:481] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - RequestedProtocols: 3
[19:30:12:581] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:12:581] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:12:581] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - RDP_NEG_RSP
[19:30:12:581] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - RDP_NEG_RSP::flags = { [0x1f] |EXTENDED_CLIENT_DATA_SUPPORTED|DYNVC_GFX_PROTOCOL_SUPPORTED|RDP_NEGRSP_RESERVED|RESTRICTED_ADMIN_MODE_SUPPORTED|REDIRECTED_AUTHENTICATION_MODE_SUPPORTED }
[19:30:12:581] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - selected_protocol: 2
[19:30:12:581] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - state: NEGO_STATE_FINAL
[19:30:12:581] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - Negotiated NLA security
[19:30:12:581] [2031054:2031640] [DEBUG][com.freerdp.core.nego] - nego_security_connect with PROTOCOL_HYBRID
[19:30:12:682] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:12:682] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:12:784] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:12:784] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:12:785] [2031054:2031640] [DEBUG][com.winpr.utils] - Could not open SAM file!
[19:30:21:480] [2031054:2031640] [DEBUG][com.winpr.sspi] - InitSecurityInterfaceExA
[19:30:21:480] [2031054:2031640] [DEBUG][com.freerdp.core.nla] - nla_client_init 411 : packageName=Negotiate ; cbMaxToken=12256
[19:30:21:480] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_INITIAL to NTLM_STATE_INITIAL
[19:30:21:480] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_INITIAL to NTLM_STATE_NEGOTIATE
[19:30:21:480] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - Write flags [0xe20882b7] NTLMSSP_NEGOTIATE_UNICODE|NTLMSSP_NEGOTIATE_OEM|NTLMSSP_REQUEST_TARGET|NTLMSSP_NEGOTIATE_SIGN|NTLMSSP_NEGOTIATE_SEAL|NTLMSSP_NEGOTIATE_LM_KEY|NTLMSSP_NEGOTIATE_NTLM|NTLMSSP_NEGOTIATE_ALWAYS_SIGN|NTLMSSP_NEGOTIATE_EXTENDED_SESSION_SECURITY|NTLMSSP_NEGOTIATE_VERSION|NTLMSSP_NEGOTIATE_128|NTLMSSP_NEGOTIATE_KEY_EXCH
[19:30:21:480] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_NEGOTIATE to NTLM_STATE_CHALLENGE
[19:30:21:480] [2031054:2031640] [DEBUG][com.freerdp.core.nla] - Client: Sending Authentication Token
[19:30:21:480] [2031054:2031640] [DEBUG][com.freerdp.core.nla] - NLA.negoToken (length = 40):
[19:30:21:481] [2031054:2031640] [DEBUG][com.freerdp.core.connection] - rdp_client_transition_to_state CONNECTION_STATE_NEGO --> CONNECTION_STATE_NLA
[19:30:21:581] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:21:581] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:21:581] [2031054:2031640] [DEBUG][com.freerdp.core.nla] - CredSSP protocol support 6, peer supports 6
[19:30:21:581] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - Read flags [0xe2898235] NTLMSSP_NEGOTIATE_UNICODE|NTLMSSP_REQUEST_TARGET|NTLMSSP_NEGOTIATE_SIGN|NTLMSSP_NEGOTIATE_SEAL|NTLMSSP_NEGOTIATE_NTLM|NTLMSSP_NEGOTIATE_ALWAYS_SIGN|NTLMSSP_TARGET_TYPE_DOMAIN|NTLMSSP_NEGOTIATE_EXTENDED_SESSION_SECURITY|NTLMSSP_NEGOTIATE_TARGET_INFO|NTLMSSP_NEGOTIATE_VERSION|NTLMSSP_NEGOTIATE_128|NTLMSSP_NEGOTIATE_KEY_EXCH
[19:30:21:581] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_CHALLENGE to NTLM_STATE_AUTHENTICATE
[19:30:21:581] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - Write flags [0xe288b235] NTLMSSP_NEGOTIATE_UNICODE|NTLMSSP_REQUEST_TARGET|NTLMSSP_NEGOTIATE_SIGN|NTLMSSP_NEGOTIATE_SEAL|NTLMSSP_NEGOTIATE_NTLM|NTLMSSP_NEGOTIATE_DOMAIN_SUPPLIED|NTLMSSP_NEGOTIATE_WORKSTATION_SUPPLIED|NTLMSSP_NEGOTIATE_ALWAYS_SIGN|NTLMSSP_NEGOTIATE_EXTENDED_SESSION_SECURITY|NTLMSSP_NEGOTIATE_TARGET_INFO|NTLMSSP_NEGOTIATE_VERSION|NTLMSSP_NEGOTIATE_128|NTLMSSP_NEGOTIATE_KEY_EXCH
[19:30:21:581] [2031054:2031640] [DEBUG][com.winpr.sspi.NTLM] - change state from NTLM_STATE_AUTHENTICATE to NTLM_STATE_FINAL
[19:30:21:581] [2031054:2031640] [DEBUG][com.freerdp.core.nla] - Client: Sending Authentication Token
[19:30:21:581] [2031054:2031640] [DEBUG][com.freerdp.core.nla] - NLA.negoToken (length = 454):
[19:30:21:581] [2031054:2031640] [DEBUG][com.freerdp.core.nla] - NLA.pubKeyAuth (length = 48):
[19:30:21:681] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:21:681] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:21:681] [2031054:2031640] [DEBUG][com.freerdp.core.nla] - Client: Sending PubKeyAuth Token
[19:30:21:681] [2031054:2031640] [DEBUG][com.freerdp.core.nla] - NLA.authInfo (length = 111):
[19:30:21:682] [2031054:2031640] [DEBUG][com.freerdp.core.connection] - rdp_client_transition_to_state CONNECTION_STATE_NLA --> CONNECTION_STATE_MCS_CONNECT
[19:30:21:782] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:21:782] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:21:782] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:21:782] [2031054:2031640] [DEBUG][com.freerdp.core.gcc] - Server rdp encryption method: NONE
[19:30:21:782] [2031054:2031640] [DEBUG][com.freerdp.core.connection] - rdp_client_transition_to_state CONNECTION_STATE_MCS_CONNECT --> CONNECTION_STATE_MCS_ATTACH_USER
[19:30:22:882] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:882] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:882] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:882] [2031054:2031640] [DEBUG][com.freerdp.core.connection] - rdp_client_transition_to_state CONNECTION_STATE_MCS_ATTACH_USER --> CONNECTION_STATE_MCS_CHANNEL_JOIN
[19:30:22:982] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:982] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:083] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:083] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:183] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:183] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:283] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:283] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:384] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:384] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:484] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:484] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:584] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:584] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:584] [2031054:2031640] [DEBUG][com.freerdp.core.info] - Client Info Packet Flags = INFO_MOUSE|INFO_DISABLECTRLALTDEL|INFO_AUTOLOGON|INFO_UNICODE|INFO_MAXIMIZESHELL|INFO_LOGONNOTIFY|INFO_COMPRESSION|INFO_ENABLEWINDOWSKEY|INFO_FORCE_ENCRYPTED_CS_PDU|INFO_LOGONERRORS|INFO_MOUSE_HAS_WHEEL|INFO_NOAUDIOPLAYBACK
[19:30:22:585] [2031054:2031640] [DEBUG][com.winpr.timezone] - tz: Bias=-60 sn='W. Europe Standard Time' dln='W. Europe Daylight Time'
[19:30:22:585] [2031054:2031640] [DEBUG][com.freerdp.core.connection] - rdp_client_transition_to_state CONNECTION_STATE_MCS_CHANNEL_JOIN --> CONNECTION_STATE_LICENSING
[19:30:22:685] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:685] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:685] [2031054:2031640] [DEBUG][com.freerdp.core.connection] - rdp_client_transition_to_state CONNECTION_STATE_LICENSING --> CONNECTION_STATE_CAPABILITIES_EXCHANGE
[19:30:22:785] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:22:785] [2031054:2031640] [DEBUG][com.freerdp.core.connection] - rdp_client_transition_to_state CONNECTION_STATE_CAPABILITIES_EXCHANGE --> CONNECTION_STATE_FINALIZATION
[19:30:22:786] [2031054:2031640] [DEBUG][com.freerdp.core.rdp] - rdp_send_data_pdu: sending data (type=0x1f size=37 channelId=1009)
[19:30:22:786] [2031054:2031640] [DEBUG][com.freerdp.core.rdp] - rdp_send_data_pdu: sending data (type=0x14 size=41 channelId=1009)
[19:30:22:786] [2031054:2031640] [DEBUG][com.freerdp.core.rdp] - rdp_send_data_pdu: sending data (type=0x14 size=41 channelId=1009)
[19:30:22:786] [2031054:2031640] [DEBUG][com.freerdp.core.rdp] - rdp_send_data_pdu: sending data (type=0x2b size=57 channelId=1009)
[19:30:22:786] [2031054:2031640] [DEBUG][com.freerdp.core.rdp] - rdp_send_data_pdu: sending data (type=0x27 size=41 channelId=1009)
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.rdp] - recv Synchronize Data PDU (0x1F), length: 22
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.rdp] - recv Control Data PDU (0x14), length: 26
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.rdp] - recv Control Data PDU (0x14), length: 26
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.rdp] - recv Font Map Data PDU (0x28), length: 26
[19:30:23:886] [2031054:2031640] [DEBUG][com.freerdp.core.connection] - rdp_client_transition_to_state CONNECTION_STATE_FINALIZATION --> CONNECTION_STATE_ACTIVE
[19:30:23:889] [2031054:2031640] [INFO][com.freerdp.gdi] - Local framebuffer format  PIXEL_FORMAT_BGRA32
[19:30:23:889] [2031054:2031640] [INFO][com.freerdp.gdi] - Remote framebuffer format PIXEL_FORMAT_BGRA32
[19:30:23:889] [2031054:2031640] [INFO][com.freerdp.channels.rdpsnd.client] - [static] Loaded fake backend for rdpsnd
[19:30:23:892] [2031054:2031640] [INFO][com.freerdp.channels.drdynvc.client] - Loading Dynamic Virtual Channel disp
[19:30:23:896] [2031054:2031640] [DEBUG][com.freerdp.channels.drdynvc.client] - register_plugin: num_plugins 1
[19:30:23:896] [2031054:2031640] [INFO][com.freerdp.channels.drdynvc.client] - Loading Dynamic Virtual Channel rdpgfx
[19:30:23:896] [2031054:2031640] [DEBUG][com.freerdp.channels.drdynvc.client] - register_plugin: num_plugins 2
[19:30:23:896] [2031054:2031640] [DEBUG][com.freerdp.channels.drdynvc.client] - create_listener: 1.Microsoft::Windows::RDS::DisplayControl.
[19:30:23:896] [2031054:2031640] [DEBUG][com.freerdp.channels.drdynvc.client] - create_listener: 2.Microsoft::Windows::RDS::Graphics.
[19:30:23:000] [2031054:2031640] [DEBUG][com.freerdp.core.heartbeat] - received Heartbeat PDU -> period=1, count1=8, count2=8
[19:30:23:000] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x5, Sp=0 cbChId=0
[19:30:23:000] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x1, Sp=2 cbChId=0
[19:30:23:000] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_create_request: ChannelId=5 ChannelName=Microsoft::Windows::RDS::Telemetry
[19:30:23:000] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - no listener
[19:30:23:000] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x1, Sp=2 cbChId=0
[19:30:23:000] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_create_request: ChannelId=7 ChannelName=Microsoft::Windows::RDS::Graphics
[19:30:23:000] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - listener Microsoft::Windows::RDS::Graphics created new channel 7
[19:30:23:000] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - channel created
[19:30:23:000] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - write_data: ChannelId=7 size=154
[19:30:23:000] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - open_channel: ChannelId 7
[19:30:23:027] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:027] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:027] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:027] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:028] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:028] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:028] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=2 cbChId=0
[19:30:23:028] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x1, Sp=2 cbChId=0
[19:30:23:028] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_create_request: ChannelId=9 ChannelName=Microsoft::Windows::RDS::Video::Control::v08.01
[19:30:23:028] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - no listener
[19:30:23:029] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:029] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x1, Sp=2 cbChId=0
[19:30:23:029] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_create_request: ChannelId=10 ChannelName=Microsoft::Windows::RDS::Video::Data::v08.01
[19:30:23:029] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - no listener
[19:30:23:029] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x1, Sp=2 cbChId=0
[19:30:23:029] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_create_request: ChannelId=11 ChannelName=Microsoft::Windows::RDS::Geometry::v08.01
[19:30:23:029] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - no listener
[19:30:23:030] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=2 cbChId=0
[19:30:23:030] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - write_data: ChannelId=7 size=20
[19:30:23:050] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:050] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:050] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:050] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:098] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:098] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x1, Sp=3 cbChId=0
[19:30:23:098] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_create_request: ChannelId=9 ChannelName=AUDIO_PLAYBACK_DVC
[19:30:23:098] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - no listener
[19:30:23:122] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:131] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:131] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x1, Sp=3 cbChId=0
[19:30:23:131] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_create_request: ChannelId=9 ChannelName=AUDIO_PLAYBACK_DVC
[19:30:23:131] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - no listener
[19:30:23:132] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:132] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x1, Sp=3 cbChId=0
[19:30:23:132] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_create_request: ChannelId=10 ChannelName=Microsoft::Windows::RDS::Input
[19:30:23:132] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - no listener
[19:30:23:136] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:136] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x1, Sp=0 cbChId=0
[19:30:23:136] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_create_request: ChannelId=11 ChannelName=Microsoft::Windows::RDS::Geometry::v08.01
[19:30:23:136] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - no listener
[19:30:23:152] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:152] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:153] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:153] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:156] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:156] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:156] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x1, Sp=0 cbChId=0
[19:30:23:156] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_create_request: ChannelId=9 ChannelName=Microsoft::Windows::RDS::Geometry::v08.01
[19:30:23:156] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - no listener
[19:30:23:158] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:178] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:179] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:179] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:184] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:184] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x1, Sp=0 cbChId=0
[19:30:23:184] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_create_request: ChannelId=9 ChannelName=RDCamera_Device_Enumerator
[19:30:23:184] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - no listener
[19:30:23:187] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:187] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:189] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:189] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:189] [2031054:2043985] [DEBUG][com.freerdp.channels.cliprdr.client] - ServerCapabilities
[19:30:23:189] [2031054:2043985] [DEBUG][com.freerdp.channels.cliprdr.client] - MonitorReady
[19:30:23:189] [2031054:2043985] [DEBUG][com.freerdp.channels.cliprdr.client] - ClientCapabilities
[19:30:23:189] [2031054:2031640] [DEBUG][com.freerdp.channels.cliprdr.client] - ClientFormatList: numFormats: 2
[19:30:23:197] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:197] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x1, Sp=0 cbChId=0
[19:30:23:197] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_create_request: ChannelId=10 ChannelName=Microsoft::Windows::RDS::DisplayControl
[19:30:23:197] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - listener Microsoft::Windows::RDS::DisplayControl created new channel 10
[19:30:23:197] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - channel created
[19:30:23:197] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - open_channel: ChannelId 10
[19:30:23:255] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:255] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:255] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:255] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:255] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:255] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:255] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:272] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:272] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=0 cbChId=0
[19:30:23:276] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:367] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:377] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:377] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:377] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:409] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:620] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:620] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=0 cbChId=0
[19:30:23:712] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:717] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:717] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x2, Sp=1 cbChId=0
[19:30:23:718] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_data_first: Sp=1 cbChId=0, ChannelId=7 Length=6636
[19:30:23:718] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:719] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:23:719] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:719] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:719] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:719] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:720] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:23:720] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:23:720] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:23:720] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - H264_METABLOCK: numRegionRects: 1
[19:30:23:720] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - regionRects[0]: left: 0 top: 0 right: 1920 bottom: 1080
[19:30:23:720] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - quantQualityVals[0]: qp: 38 r: 0 p: 0 qualityVal: 44
[19:30:23:734] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:734] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:734] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:734] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:734] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:734] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:735] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:735] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:735] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:735] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:780] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:23:780] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:24:821] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:24:821] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:24:821] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:24:821] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:24:821] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:24:821] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:24:821] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Sending FlowControlAck RTS PDU
[19:30:24:821] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:24:821] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:24:821] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:24:966] [2031054:2043991] [ERROR][com.freerdp.codec] - Failed to transfer video frame (status=-22) (Invalid argument)
[19:30:24:966] [2031054:2043991] [WARN][com.freerdp.gdi] - avc444_decompress failure: 0, ignoring update.
[19:30:24:966] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - write_data: ChannelId=7 size=20
[19:30:24:966] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x2, Sp=1 cbChId=0
[19:30:24:966] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - process_data_first: Sp=1 cbChId=0, ChannelId=7 Length=11370
[19:30:24:966] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:24:966] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:24:966] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:24:966] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:24:966] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:24:966] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:24:966] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:24:966] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - H264_METABLOCK: numRegionRects: 1
[19:30:24:966] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - regionRects[0]: left: 0 top: 0 right: 1920 bottom: 1080
[19:30:24:966] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - quantQualityVals[0]: qp: 38 r: 0 p: 0 qualityVal: 44
[19:30:24:066] [2031054:2031640] [DEBUG][com.freerdp.core.gateway.rts] - Reading PDU type PTYPE_RESPONSE
[19:30:24:120] [2031054:2043991] [ERROR][com.freerdp.codec] - Failed to transfer video frame (status=-22) (Invalid argument)
[19:30:24:120] [2031054:2043991] [WARN][com.freerdp.gdi] - avc444_decompress failure: 0, ignoring update.
[19:30:24:120] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:24:120] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - write_data: ChannelId=7 size=20
[19:30:24:120] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:24:120] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - H264_METABLOCK: numRegionRects: 1
[19:30:24:120] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - regionRects[0]: left: 0 top: 0 right: 1920 bottom: 1080
[19:30:24:120] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - quantQualityVals[0]: qp: 38 r: 0 p: 1 qualityVal: 44
[19:30:24:130] [2031054:2043991] [ERROR][com.freerdp.codec] - Failed to transfer video frame (status=-22) (Invalid argument)
[19:30:24:130] [2031054:2043991] [WARN][com.freerdp.gdi] - avc444_decompress failure: 0, ignoring update.
[19:30:24:130] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - write_data: ChannelId=7 size=20
[19:30:24:130] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:24:131] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - H264_METABLOCK: numRegionRects: 1
[19:30:24:131] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - regionRects[0]: left: 0 top: 0 right: 1920 bottom: 1080
[19:30:24:131] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - quantQualityVals[0]: qp: 38 r: 0 p: 1 qualityVal: 44
[19:30:24:131] [2031054:2043991] [ERROR][com.freerdp.codec] - Failed to transfer video frame (status=-22) (Invalid argument)
[19:30:24:131] [2031054:2043991] [WARN][com.freerdp.gdi] - avc444_decompress failure: 0, ignoring update.
[19:30:24:131] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - write_data: ChannelId=7 size=20
[19:30:24:132] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:24:132] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - H264_METABLOCK: numRegionRects: 1
[19:30:24:132] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - regionRects[0]: left: 0 top: 0 right: 1920 bottom: 1080
[19:30:24:132] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - quantQualityVals[0]: qp: 38 r: 0 p: 1 qualityVal: 44
[19:30:24:132] [2031054:2043991] [ERROR][com.freerdp.codec] - Failed to transfer video frame (status=-22) (Invalid argument)
[19:30:24:132] [2031054:2043991] [WARN][com.freerdp.gdi] - avc444_decompress failure: 0, ignoring update.
[19:30:24:133] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - write_data: ChannelId=7 size=20
[19:30:24:133] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:24:133] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - H264_METABLOCK: numRegionRects: 1
[19:30:24:133] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - regionRects[0]: left: 0 top: 0 right: 1920 bottom: 1080
[19:30:24:133] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - quantQualityVals[0]: qp: 38 r: 0 p: 1 qualityVal: 44
[19:30:24:134] [2031054:2043991] [ERROR][com.freerdp.codec] - Failed to transfer video frame (status=-22) (Invalid argument)
[19:30:24:134] [2031054:2043991] [WARN][com.freerdp.gdi] - avc444_decompress failure: 0, ignoring update.
[19:30:24:134] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - write_data: ChannelId=7 size=20
[19:30:24:134] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - order_recv: Cmd=0x3, Sp=1 cbChId=0
[19:30:24:134] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - H264_METABLOCK: numRegionRects: 1
[19:30:24:134] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - regionRects[0]: left: 0 top: 0 right: 1920 bottom: 1080
[19:30:24:134] [2031054:2043991] [DEBUG][com.freerdp.channels.rdpgfx.client] - quantQualityVals[0]: qp: 38 r: 0 p: 1 qualityVal: 44
[19:30:24:135] [2031054:2043991] [ERROR][com.freerdp.codec] - Failed to transfer video frame (status=-22) (Invalid argument)
[19:30:24:135] [2031054:2043991] [WARN][com.freerdp.gdi] - avc444_decompress failure: 0, ignoring update.
[19:30:24:135] [2031054:2043991] [DEBUG][com.freerdp.channels.drdynvc.client] - write_data: ChannelId=7 size=20
```
### Expected behavior

A working RDP session.

### Additional context

I'm not sure if this is related to remmina itself or to freerdp. I guess freerdp, but maybe it's the integration between the two.

### Notify maintainers

Remmina: @melsigl  @ryantm
FreeRDP: @peterhoeg @lheckemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.9, NixOS, 23.05 (Stoat), 23.05.20221127.a115bb9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos, nixpkgs"`
 - channels(rick): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203807
