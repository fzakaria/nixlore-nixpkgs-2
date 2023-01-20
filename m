From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: fails to use gstreamer
Date: Fri, 20 Jan 2023 20:33:10 +0000
Message-ID: <207641.c1398899666@nixpkgs.nixlore.dev>
In-Reply-To: <207641@nixpkgs.nixlore.dev>
References: <207641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207641#issuecomment-1398899666
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Ignore this, duplicate of #132352.

Interestingly, Oblivion (downloaded from GOG) doesn't work at all (crashes at startup) when using Wine without Bottles (tried both Wine GE and Staging). I don't know if that's related or if I should open another issue.
EDIT: Tested with and without DXVK, both on a clean prefix.

If I instead use Wine from Bottles (even system Wine Staging) then it launches successfully (without menu music).

With system Wine without Bottles:

  Logs
```
002c:fixme:winediag:LdrInitializeThunk wine-staging 7.20 is a testing version containing experimental patches.
002c:fixme:winediag:LdrInitializeThunk Please mention your exact version when filing bug reports on winehq.org.
002c:err:wineboot:process_run_key Error running cmd L"C:\\windows\\system32\\winemenubuilder.exe -r" (126).
007c:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
007c:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
007c:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
007c:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
007c:fixme:wineusb:query_id Unhandled ID query type 0x5.
007c:fixme:wineusb:query_id Unhandled ID query type 0x5.
007c:fixme:wineusb:query_id Unhandled ID query type 0x5.
010c:fixme:ntdll:NtQuerySystemInformation info_class SYSTEM_PERFORMANCE_INFORMATION
00c8:fixme:imm:ImeSetActiveContext (0000000000010026, 0): stub
00c8:fixme:imm:ImmReleaseContext (0000000000010020, 0000000000010026): stub
010c:fixme:imm:ImeSetActiveContext (00010068, 1): stub
010c:fixme:imm:ImmReleaseContext (00020060, 00010068): stub
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_HAL, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B8G8R8X8_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:d3d:wined3d_check_device_format_conversion output 00EFB978, device_type WINED3D_DEVICE_TYPE_REF, src_format WINED3DFMT_B5G6R5_UNORM, dst_format WINED3DFMT_B8G8R8X8_UNORM stub!
010c:fixme:rawinput:NtUserRegisterRawInputDevices Unhandled flags 0x230 for device 0.
wine: Unhandled page fault on read access to 00000004 at address 0058DC7C (thread 010c), starting debugger...
012c:fixme:imm:ImeSetActiveContext (000100BC, 1): stub
012c:fixme:imm:ImmReleaseContext (000100C6, 000100BC): stub
0138:fixme:imm:ImeSetActiveContext (000000000001008C, 0): stub
0138:fixme:imm:ImmReleaseContext (0000000000010086, 000000000001008C): stub
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
Unhandled exception: page fault on read access to 0x00000004 in 32-bit code (0x0058dc7c).
012c:fixme:dbghelp:elf_search_auxv can't find symbol in module
Register dump:
 CS:0023 SS:002b DS:002b ES:002b FS:0063 GS:006b
 EIP:0058dc7c ESP:00dae674 EBP:00000000 EFLAGS:00010246(  R- --  I  Z- -P- )
 EAX:00000000 EBX:00000000 ECX:1ce4e8dd EDX:00000000
 ESI:00000000 EDI:00a691d8
Stack dump:
0x00dae674:  00000000 00000000 1c3e0e5d 20001594
0x00dae684:  1c000f28 00000000 00000000 00daf500
0x00dae694:  00dae88c 7fffffa6 00dae834 1600080c
0x00dae6a4:  00a691d8 00002800 00000000 00000000
0x00dae6b4:  00000000 1c3e0d65 00802431 00dae834
0x00dae6c4:  00000000 1c3e0e11 00000001 00000000
Backtrace:
=>0 0x0058dc7c in oblivion (+0x18dc7c) (0x00000000)
0x0058dc7c oblivion+0x18dc7c: movl      0x4(%ebp),%ecx
Modules:
Module  Address                 Debug info      Name (120 modules)
PE      00400000-00baf000       Export          oblivion
PE      01100000-01160000       Deferred        dsound
PE      01160000-011ac000       Deferred        shlwapi
PE      011b0000-013ff000       Deferred        d3dx9_27
PE      18000000-18068000       Deferred        binkw32
PE      61fc0000-62001000       Deferred        dinput8
PE      62500000-62615000       Deferred        oleaut32
PE      63e40000-63e6d000       Deferred        winepulse
PE      643c0000-643e6000       Deferred        ws2_32
PE      646c0000-646ed000       Deferred        iphlpapi
PE      64a80000-64ab9000       Deferred        win32u
PE      65480000-65505000       Deferred        rpcrt4
PE      65680000-6571b000       Deferred        msvcrt
PE      66080000-6609a000       Deferred        msacm32
PE      66380000-66496000       Deferred        ole32
PE      66640000-6664c000       Deferred        version
PE      667c0000-667d8000       Deferred        shcore
PE      67500000-67518000       Deferred        imm32
PE      67bc0000-67cfd000       Deferred        comctl32
PE      684c0000-68514000       Deferred        combase
PE      68880000-68a1f000       Deferred        user32
PE      69840000-6987e000       Deferred        advapi32
PE      69bc0000-69bcf000       Deferred        wsock32
PE      6aac0000-6ab83000       Deferred        ucrtbase
PE      6acc0000-6ace9000       Deferred        mmdevapi
PE      6aec0000-6af2f000       Deferred        setupapi
PE      6afc0000-6afcc000       Deferred        aclui
PE      6bb40000-6bb67000       Deferred        winex11
PE      6bbc0000-6bbe8000       Deferred        sechost
PE      6cc80000-6cee4000       Deferred        wined3d
PE      6da80000-6dafa000       Deferred        gdi32
PE      6ecc0000-6ecd4000       Deferred        dnsapi
PE      6f1c0000-6f1f2000       Deferred        d3d9
PE      6f240000-6f28f000       Deferred        winmm
PE      6f6c0000-6f6ca000       Deferred        nsi
PE      70d80000-70db3000       Deferred        uxtheme
PE      71080000-7108e000       Deferred        hid
PE      71400000-71cd8000       Deferred        shell32
ELF     7a800000-7a949000       Deferred        opengl32<elf>
  \-PE  7a840000-7a949000       \               opengl32
PE      7b000000-7b129000       Deferred        kernelbase
PE      7b600000-7b653000       Deferred        kernel32
PE      7bc00000-7bc9e000       Deferred        ntdll
ELF     7d000000-7d006000       Deferred        <wine-loader>
ELF     7e32e000-7e337000       Deferred        libxfixes.so.3
ELF     7e337000-7e344000       Deferred        libxcursor.so.1
ELF     7e344000-7e359000       Deferred        libxi.so.6
ELF     7e359000-7e35e000       Deferred        libxcomposite.so.1
ELF     7e35e000-7e36d000       Deferred        libxrandr.so.2
ELF     7e36d000-7e37b000       Deferred        libxrender.so.1
ELF     7e37b000-7e383000       Deferred        libxxf86vm.so.1
ELF     7e383000-7e388000       Deferred        libxinerama.so.1
ELF     7e388000-7e38f000       Deferred        libxdmcp.so.6
ELF     7e38f000-7e394000       Deferred        libxau.so.6
ELF     7e394000-7e3c3000       Deferred        libxcb.so.1
ELF     7e3c3000-7e519000       Deferred        libx11.so.6
ELF     7e519000-7e52f000       Deferred        libxext.so.6
ELF     7e52f000-7e5ad000       Deferred        winex11.so
ELF     7e67a000-7e6ab000       Deferred        libexpat.so.1
ELF     7e6ab000-7e6fe000       Deferred        libfontconfig.so.1
ELF     7e6fe000-7e721000       Deferred        libbrotlicommon.so.1
ELF     7e721000-7e761000       Deferred        libpng16.so.16
ELF     7e761000-7e832000       Deferred        libfreetype.so.6
ELF     7e832000-7e988000       Deferred        win32u.so
ELF     7ee21000-7ee2f000       Deferred        libbrotlidec.so.1
ELF     7ee2f000-7ee41000       Deferred        libbz2.so.1
ELF     7ee41000-7ee5e000       Deferred        libz.so.1
ELF     7ee5e000-7ee65000       Deferred        ws2_32.so
ELF     7ee65000-7ee77000       Deferred        libresolv.so.2
ELF     7ee77000-7f000000       Dwarf           libwine.so.1
ELF     e3200000-e3685000       Deferred        libcrypto.so.3
ELF     e4200000-ebc0f000       Deferred        libllvm-14.so
ELF     ebcc4000-ebd7c000       Deferred        libssl.so
ELF     edc80000-ede00000       Deferred        libxml2.so.2
ELF     f1200000-f2cb8000       Deferred        radeonsi_dri.so
ELF     f2df1000-f2dfe000       Deferred        libpciaccess.so.0
ELF     f2dfe000-f2e29000       Deferred        libdrm_intel.so.1
ELF     f2e29000-f2e34000       Deferred        libdrm_nouveau.so.2
ELF     f2e34000-f2e42000       Deferred        libdrm_amdgpu.so.1
ELF     f2e42000-f2e5b000       Deferred        libelf.so.0
ELF     f2e5b000-f2e6b000       Deferred        libdrm_radeon.so.1
ELF     f2e6b000-f2e75000       Deferred        libxcb-xfixes.so.0
ELF     f2e75000-f2e7e000       Deferred        libxcb-sync.so.1
ELF     f2e7e000-f2f03000       Deferred        libglx_mesa.so.0
ELF     f2f03000-f2f7f000       Deferred        libgldispatch.so.0
ELF     f30a2000-f3119000       Deferred        libncursesw.so.6
ELF     f3119000-f3125000       Deferred        libffi.so.8
ELF     f3127000-f312c000       Deferred        libxcb-present.so.0
ELF     f312c000-f3133000       Deferred        libxcb-dri3.so.0
ELF     f3133000-f3151000       Deferred        libxcb-glx.so.0
ELF     f3151000-f3179000       Deferred        libglapi.so.0
ELF     f3179000-f3199000       Deferred        libgcc_s.so.1
ELF     f3199000-f31b2000       Deferred        libdrm.so.2
ELF     f31b2000-f31ef000       Deferred        libglx.so.0
ELF     f31ef000-f3263000       Deferred        libgl.so.1
ELF     f3263000-f32f0000       Deferred        libvulkan.so.1
ELF     f7603000-f7608000       Deferred        libxshmfence.so.1
ELF     f7608000-f760f000       Deferred        libxcb-dri2.so.0
ELF     f760f000-f761b000       Deferred        libcap.so.2
ELF     f761b000-f7626000       Deferred        libogg.so.0
ELF     f7626000-f7687000       Deferred        libopus.so.0
ELF     f7687000-f7714000       Deferred        libvorbisenc.so.2
ELF     f7714000-f7744000       Deferred        libvorbis.so.0
ELF     f7744000-f77b7000       Deferred        libflac.so.12
ELF     f77b7000-f78b4000       Deferred        libsystemd.so.0
ELF     f78b4000-f794e000       Deferred        libsndfile.so.1
ELF     f794e000-f79b1000       Deferred        libdbus-1.so.3
ELF     f79b1000-f7a41000       Deferred        libpulsecommon-16.1.so
ELF     f7a41000-f7aa0000       Deferred        libpulse.so.0
ELF     f7af1000-f7af7000       Deferred        dnsapi.so
ELF     f7af7000-f7c00000       Deferred        libm.so.6
ELF     f7c00000-f7e2d000       Deferred        libc.so.6
ELF     f7e30000-f7e35000       Deferred        libxcb-shm.so.0
ELF     f7e35000-f7e3a000       Deferred        libx11-xcb.so.1
ELF     f7e3a000-f7e4f000       Deferred        winepulse.so
ELF     f7ea6000-f7eab000       Deferred        librt.so.1
ELF     f7eab000-f7eb0000       Deferred        libdl.so.2
ELF     f7eb0000-f7eb5000       Deferred        libpthread.so.0
ELF     f7eb9000-f7f79000       Deferred        ntdll.so
ELF     f7f81000-f7fb9000       Deferred        ld-linux.so.2
Threads:
process  tid      prio    name (all IDs are in hex)
00000020 start.exe
        ["C:\windows\syswow64\start.exe" /exec /home/public/games/gog/Oblivion/Oblivion.exe]
        00000024    0
00000038 services.exe
        0000003c    0
        00000040    0     wine_rpcrt4_server
        0000004c    0     wine_rpcrt4_io
        00000050    0     wine_threadpool_worker
        00000070    0     wine_rpcrt4_io
        0000009c    0     wine_rpcrt4_io
        000000b4    0     wine_rpcrt4_io
        000000e0    0     wine_rpcrt4_io
        000000e4    0     wine_threadpool_worker
00000044 winedevice.exe
        00000048    0
        00000054    0
        00000058    0     wine_sechost_service
        0000005c    0
        00000060    0
        00000064    0
        000000c0    0
00000068 winedevice.exe
        0000006c    0
        00000074    0
        00000078    0     wine_sechost_service
        0000007c    0
        00000080    0
        00000084    0
        00000088    0
        0000008c    0
        00000090    0
00000094 plugplay.exe
        00000098    0
        000000a0    0
        000000a4    0     wine_sechost_service
        000000a8    0     wine_rpcrt4_server
000000ac svchost.exe
        000000b0    0
        000000b8    0
        000000bc    0     wine_sechost_service
000000c4 explorer.exe
        000000c8    0
        000000cc    0
        000000d0    0     wine_rpcrt4_server
000000d8 rpcss.exe
        000000dc    0
        000000e8    0
        000000ec    0     wine_sechost_service
        000000f0    0     wine_rpcrt4_server
        000000f4    0     wine_rpcrt4_server
        000000f8    0     wine_rpcrt4_io
        000000fc    0     wine_threadpool_worker
        00000144    0     wine_rpcrt4_io
00000100 conhost.exe
        00000104    0
00000108 (D) X:\Oblivion\Oblivion.exe
        ["X:\Oblivion\Oblivion.exe" ]
        0000010c    0 <== wined3d_set_window_state
        00000110   15
        00000114   15
        00000118   15
        0000011c    0     wined3d_cs
        00000120    0
        00000130    0
00000134 explorer.exe
        00000138    0
        0000013c    0
        00000140    0     wine_rpcrt4_server
System information:
    Wine build: wine-7.20 (Staging)
    Platform: i386 (WOW64)
    Version: Windows 10
    Host system: Linux
    Host version: 6.1.3-zen1
```
In another setup (system Wine GE with Bottles, make sure that Steam runtime is **disabled**), Oblivion crashes when it should get to the main menu (interestingly, Wine doesn't show any window about the crash, unlike the previous case), and I get these logs:
```
(wine:751): GStreamer-WARNING **: 21:22:05.847: Failed to load plugin '/usr/lib32/gstreamer-1.0/libgstximagesink.so': /usr/lib32/gstreamer-1.0/libgstximagesink.so: wrong ELF class: ELFCLASS64

(wine:751): GStreamer-WARNING **: 21:22:05.847: Failed to load plugin '/usr/lib32/gstreamer-1.0/libgstximagesrc.so': /usr/lib32/gstreamer-1.0/libgstximagesrc.so: wrong ELF class: ELFCLASS64

(wine:751): GStreamer-WARNING **: 21:22:05.847: Failed to load plugin '/usr/lib32/gstreamer-1.0/libgstxingmux.so': /usr/lib32/gstreamer-1.0/libgstxingmux.so: wrong ELF class: ELFCLASS64
```
And more.

I don't know why all of this happens.

EDIT: System Wine now crashes like Wine GE.
